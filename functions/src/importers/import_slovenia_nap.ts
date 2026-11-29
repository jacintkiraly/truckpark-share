import {readFile} from "node:fs/promises";
import {resolve} from "node:path";
import {getApp, getApps, initializeApp} from "firebase-admin/app";
import {
  getFirestore,
  type DocumentData,
} from "firebase-admin/firestore";

type JsonObject = Record<string, unknown>;

type NapRecord = {
  documentId: string;
  data: JsonObject;
};

function isObject(value: unknown): value is JsonObject {
  return typeof value === "object" &&
    value !== null &&
    !Array.isArray(value);
}

function validateRecord(value: unknown, line: number): NapRecord {
  if (!isObject(value) || !isObject(value.data)) {
    throw new Error(`Invalid JSONL record at line ${line}.`);
  }

  const documentId = value.documentId;
  const data = value.data;
  const source = data.source;
  const services = data.services;

  if (typeof documentId !== "string" || !isObject(source)) {
    throw new Error(`Missing document ID or source at line ${line}.`);
  }

  const sourceId = source.sourceId;

  if (
    source.provider !== "Slovenia NAP" ||
    typeof sourceId !== "string"
  ) {
    throw new Error(`Invalid NAP source at line ${line}.`);
  }

  const expectedId =
    `tps_nap_si_${sourceId.replace(/-/g, "").toLowerCase()}`;

  if (documentId !== expectedId) {
    throw new Error(`Unexpected document ID at line ${line}.`);
  }

  if (
    data.countryCode !== "SI" ||
    typeof data.name !== "string" ||
    typeof data.latitude !== "number" ||
    typeof data.longitude !== "number" ||
    !Number.isFinite(data.latitude) ||
    !Number.isFinite(data.longitude)
  ) {
    throw new Error(`Invalid parking data at line ${line}.`);
  }

  if (
    typeof data.geohash !== "string" ||
    !/^[0123456789bcdefghjkmnpqrstuvwxyz]{10}$/.test(data.geohash)
  ) {
    throw new Error(`Invalid geohash at line ${line}.`);
  }

  if (!isObject(services)) {
    throw new Error(`Missing services at line ${line}.`);
  }

  const allowed = ["available", "unavailable", "unknown"];

  for (const [key, status] of Object.entries(services)) {
    if (
      typeof status !== "string" ||
      !allowed.includes(status)
    ) {
      throw new Error(
        `Invalid service status "${key}" at line ${line}.`,
      );
    }
  }

  if (
    !Array.isArray(data.capacityGroups) ||
    !Array.isArray(data.sources)
  ) {
    throw new Error(`Invalid capacity or sources at line ${line}.`);
  }

  return {
    documentId,
    data,
  };
}

function ensureOwnedByNap(
  snapshotData: DocumentData | undefined,
  record: NapRecord,
): void {
  if (!snapshotData) return;

  const existingSource = snapshotData.source;

  const incomingSource = record.data.source as JsonObject;

  if (
    !isObject(existingSource) ||
    existingSource.provider !== "Slovenia NAP" ||
    existingSource.sourceId !== incomingSource.sourceId
  ) {
    throw new Error(
      `Import stopped: document ${record.documentId} ` +
      "already belongs to another source.",
    );
  }
}

function mergeSources(
  existingData: DocumentData | undefined,
  incomingData: JsonObject,
): unknown[] {
  const oldSources = Array.isArray(existingData?.sources)
    ? existingData.sources
    : [];

  const newSources = Array.isArray(incomingData.sources)
    ? incomingData.sources
    : [];

  const incomingSource = incomingData.source as JsonObject;

  const preserved = oldSources.filter((item: unknown) => {
    if (!isObject(item)) return true;

    return !(
      item.provider === incomingSource.provider &&
      item.sourceId === incomingSource.sourceId
    );
  });

  return [...preserved, ...newSources];
}

async function main(): Promise<void> {
  const inputArgument = process.argv[2];
  const writeEnabled = process.argv.includes("--write");
  const remoteCheck =
    writeEnabled || process.argv.includes("--check-remote");

  if (!inputArgument) {
    throw new Error(
      "Usage: node import_slovenia_nap.js <input.jsonl> [--write]",
    );
  }

  const inputPath = resolve(inputArgument);
  const jsonl = await readFile(inputPath, "utf8");

  const lines = jsonl
    .split(/\r?\n/)
    .filter((line) => line.trim() !== "");

  if (lines.length === 0) {
    throw new Error("The input file is empty.");
  }

  const records = lines.map((line, index) =>
    validateRecord(JSON.parse(line) as unknown, index + 1)
  );

  const ids = new Set<string>();

  for (const record of records) {
    if (ids.has(record.documentId)) {
      throw new Error(`Duplicate document ID: ${record.documentId}`);
    }
    ids.add(record.documentId);
  }

  if (!remoteCheck) {
    console.log("Slovenia NAP local validation");
    console.log(`Input records: ${records.length}`);
    console.log(`Unique document IDs: ${ids.size}`);
    console.log("Mode: LOCAL DRY RUN");
    console.log("Firestore reads: NONE");
    console.log("Firestore writes: NONE");
    console.log("Use --check-remote for an authenticated remote preflight.");
    return;
  }

  const firebaseConfig = JSON.parse(
    await readFile(
      resolve(__dirname, "..", "..", "..", ".firebaserc"),
      "utf8",
    ),
  ) as JsonObject;

  const projects = firebaseConfig.projects;

  if (!isObject(projects) || typeof projects.default !== "string") {
    throw new Error("Default Firebase project not found in .firebaserc.");
  }

  const projectId = projects.default;

  const app = getApps().length > 0
    ? getApp()
    : initializeApp({projectId});

  const db = getFirestore(app);

  const references = records.map((record) =>
    db.collection("parking_spots").doc(record.documentId)
  );

  const existingSnapshots = await Promise.all(
    references.map((reference) => reference.get()),
  );

  let createCount = 0;
  let updateCount = 0;

  existingSnapshots.forEach((snapshot, index) => {
    if (snapshot.exists) {
      ensureOwnedByNap(
        snapshot.data(),
        records[index],
      );
      updateCount++;
    } else {
      createCount++;
    }
  });

  console.log("Slovenia NAP Firestore import preflight");
  console.log(`Firebase project: ${projectId}`);
  console.log(`Input records: ${records.length}`);
  console.log(`New documents: ${createCount}`);
  console.log(`Existing NAP documents: ${updateCount}`);

  if (!writeEnabled) {
    console.log("Mode: REMOTE PREFLIGHT (READ ONLY)");
    console.log("Firestore reads: completed");
    console.log("Firestore writes: NONE");
    console.log("Use --write only after reviewing this result.");
    return;
  }

  await db.runTransaction(async (transaction) => {
    const snapshots = await Promise.all(
      references.map((reference) => transaction.get(reference)),
    );

    const writes = snapshots.map((snapshot, index) => {
      const record = records[index];

      ensureOwnedByNap(snapshot.data(), record);

      const payload = {
        ...record.data,
        sources: mergeSources(snapshot.data(), record.data),
      };

      return {
        reference: references[index],
        payload,
      };
    });

    for (const write of writes) {
      transaction.set(
        write.reference,
        write.payload,
        {merge: true},
      );
    }
  });

  console.log("Mode: WRITE");
  console.log(`Successfully imported: ${records.length}`);
}

void main().catch((error: unknown) => {
  console.error("Slovenia NAP import failed.");

  if (error instanceof Error) {
    console.error(error.message);
  } else {
    console.error(error);
  }

  process.exitCode = 1;
});


