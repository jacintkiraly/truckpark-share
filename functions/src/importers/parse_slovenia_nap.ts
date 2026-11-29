import {readFile, writeFile, mkdir} from "node:fs/promises";
import {dirname, resolve} from "node:path";
import {XMLParser} from "fast-xml-parser";

type XmlNode =
  | string
  | number
  | boolean
  | null
  | XmlNode[]
  | {[key: string]: XmlNode};

type CapacityGroup = {
  spaces: number | null;
  categories: Record<string, string>;
};

const parser = new XMLParser({
  ignoreAttributes: false,
  attributeNamePrefix: "@_",
  removeNSPrefix: true,
  trimValues: true,
  parseTagValue: false,
  parseAttributeValue: false,
  textNodeName: "#text",
  isArray: (name: string) => [
    "parkingRecord",
    "groupOfParkingSpaces",
    "value",
  ].includes(name),
});

function isObject(
  value: XmlNode | undefined,
): value is {[key: string]: XmlNode} {
  return typeof value === "object" &&
    value !== null &&
    !Array.isArray(value);
}

function asArray(value: XmlNode | undefined): XmlNode[] {
  if (value === undefined || value === null) return [];
  return Array.isArray(value) ? value : [value];
}

/**
 * Recursively finds all elements with the requested local name.
 */
function findAll(node: XmlNode, name: string): XmlNode[] {
  if (Array.isArray(node)) {
    return node.flatMap((item) => findAll(item, name));
  }

  if (!isObject(node)) return [];

  const result: XmlNode[] = [];

  for (const [key, value] of Object.entries(node)) {
    if (key === name) {
      result.push(...asArray(value));
    } else if (!key.startsWith("@_") && key !== "#text") {
      result.push(...findAll(value, name));
    }
  }

  return result;
}

function directChild(
  node: XmlNode,
  name: string,
): XmlNode | undefined {
  if (!isObject(node)) return undefined;
  return node[name];
}

/**
 * Reads text from a scalar or a nested XML element.
 */
function readText(value: XmlNode | undefined): string {
  if (value === undefined || value === null) return "";

  if (typeof value === "string" || typeof value === "number") {
    return String(value).trim();
  }

  if (typeof value === "boolean") {
    return String(value);
  }

  if (Array.isArray(value)) {
    return value.length > 0 ? readText(value[0]) : "";
  }

  if (isObject(value)) {
    if (value["#text"] !== undefined) {
      return readText(value["#text"]);
    }

    for (const [key, child] of Object.entries(value)) {
      if (!key.startsWith("@_") && key !== "#text") {
        const result = readText(child);
        if (result !== "") return result;
      }
    }
  }

  return "";
}

function attribute(
  node: XmlNode,
  name: string,
): string {
  if (!isObject(node)) return "";
  return readText(node[`@_${name}`]);
}

function firstText(node: XmlNode, name: string): string {
  return readText(findAll(node, name)[0]);
}

function parseNumber(value: string): number | null {
  if (value.trim() === "") return null;

  const parsed = Number(value.replace(",", "."));

  return Number.isFinite(parsed) ? parsed : null;
}

function selectParkingName(record: XmlNode): string {
  const nameNode = findAll(record, "parkingName")[0];

  if (!nameNode) return "";

  const values = findAll(nameNode, "value")
    .map((value) => ({
      language: attribute(value, "lang").toLowerCase(),
      text: readText(value),
    }))
    .filter((item) => item.text !== "");

  const english = values.find((item) =>
    item.language === "en" || item.language.startsWith("en-")
  );

  return english?.text ?? values[0]?.text ?? readText(nameNode);
}

/**
 * Encodes a coordinate using the standard geohash Base32 alphabet.
 */
function encodeGeohash(
  latitude: number,
  longitude: number,
  precision = 10,
): string {
  const alphabet = "0123456789bcdefghjkmnpqrstuvwxyz";

  let latMin = -90;
  let latMax = 90;
  let lonMin = -180;
  let lonMax = 180;

  let evenBit = true;
  let bit = 0;
  let character = 0;
  let result = "";

  while (result.length < precision) {
    if (evenBit) {
      const midpoint = (lonMin + lonMax) / 2;

      if (longitude >= midpoint) {
        character |= 1 << (4 - bit);
        lonMin = midpoint;
      } else {
        lonMax = midpoint;
      }
    } else {
      const midpoint = (latMin + latMax) / 2;

      if (latitude >= midpoint) {
        character |= 1 << (4 - bit);
        latMin = midpoint;
      } else {
        latMax = midpoint;
      }
    }

    evenBit = !evenBit;

    if (bit < 4) {
      bit++;
    } else {
      result += alphabet[character];
      bit = 0;
      character = 0;
    }
  }

  return result;
}

type Availability =
  | "available"
  | "unavailable"
  | "unknown";

function explicitAvailability(node: XmlNode): Availability {
  const candidates: string[] = [readText(node)];

  for (const key of [
    "parkingEquipmentOrServiceFacilityStatus",
    "availability",
    "status",
  ]) {
    candidates.push(...findAll(node, key).map(readText));
  }

  if (isObject(node)) {
    for (const [key, value] of Object.entries(node)) {
      if (key.startsWith("@_")) {
        candidates.push(readText(value));
      }
    }
  }

  const normalized = candidates
    .join(" ")
    .toLowerCase()
    .replace(/[_-]/g, " ");

  if (
    /unavailable|not available|notavailable|false|\bno\b/.test(normalized)
  ) {
    return "unavailable";
  }

  if (
    /\bavailable\b|\btrue\b|\byes\b/.test(normalized)
  ) {
    return "available";
  }

  return "unknown";
}

function equipmentAvailability(
  record: XmlNode,
  equipmentTypes: string[],
): Availability {
  const statuses: Availability[] = [];

  const visit = (node: XmlNode): void => {
    if (Array.isArray(node)) {
      node.forEach(visit);
      return;
    }

    if (!isObject(node)) return;

    const equipmentType = readText(
      directChild(node, "equipmentType"),
    );

    if (equipmentTypes.includes(equipmentType)) {
      const rawStatus = readText(
        directChild(node, "availability"),
      ).toLowerCase();

      if (rawStatus === "available") {
        statuses.push("available");
      } else if (
        rawStatus.includes("unavailable") ||
        rawStatus.includes("notavailable")
      ) {
        statuses.push("unavailable");
      } else {
        statuses.push("unknown");
      }
    }

    for (const [key, value] of Object.entries(node)) {
      if (!key.startsWith("@_") && key !== "#text") {
        visit(value);
      }
    }
  };

  visit(record);

  if (statuses.length === 0) return "unknown";
  if (statuses.includes("available")) return "available";

  if (statuses.every((status) => status === "unavailable")) {
    return "unavailable";
  }

  return "unknown";
}

function serviceAvailability(
  record: XmlNode,
  elementNames: string[],
): Availability {
  const matches = elementNames.flatMap((name) => findAll(record, name));

  if (matches.length === 0) return "unknown";

  const statuses = matches.map(explicitAvailability);

  if (statuses.includes("available")) return "available";

  if (statuses.every((status) => status === "unavailable")) {
    return "unavailable";
  }

  return "unknown";
}
function parseCapacityGroups(record: XmlNode): CapacityGroup[] {
  const groups = findAll(record, "groupOfParkingSpaces");

  const result: CapacityGroup[] = groups.map((group) => {
    const rawSpaces = parseNumber(
      firstText(group, "parkingNumberOfSpaces"),
    );

    const categories: Record<string, string> = {};

    for (const key of [
      "vehicleType",
      "parkingTypeOfGroup",
      "loadType2",
    ]) {
      const value = firstText(group, key);
      if (value !== "") categories[key] = value;
    }

    return {
      spaces: rawSpaces !== null && rawSpaces > 0
        ? Math.floor(rawSpaces)
        : null,
      categories,
    };
  }).filter((group) =>
    group.spaces !== null || Object.keys(group.categories).length > 0
  );

  const totalSpaces = parseNumber(
    readText(directChild(record, "parkingNumberOfSpaces")),
  );

  if (
    totalSpaces !== null &&
    totalSpaces > 0 &&
    !result.some((group) => group.spaces !== null)
  ) {
    result.unshift({
      spaces: Math.floor(totalSpaces),
      categories: {vehicleType: "lorry"},
    });
  }

  return result;
}

function mapRecord(
  record: XmlNode,
  importedAt: string,
): {documentId: string; data: Record<string, unknown>} {
  const externalId = attribute(record, "id");
  const recordVersion = attribute(record, "version");
  const name = selectParkingName(record);

  const latitude = parseNumber(firstText(record, "latitude"));
  const longitude = parseNumber(firstText(record, "longitude"));

  if (!externalId) {
    throw new Error("A parkingRecord has no external ID.");
  }

  if (!name) {
    throw new Error(`Record ${externalId} has no usable name.`);
  }

  if (
    latitude === null ||
    longitude === null ||
    latitude < -90 ||
    latitude > 90 ||
    longitude < -180 ||
    longitude > 180
  ) {
    throw new Error(`Record ${externalId} has invalid coordinates.`);
  }

  const documentId =
    `tps_nap_si_${externalId.replace(/-/g, "").toLowerCase()}`;

  const source = {
    provider: "Slovenia NAP",
    sourceId: externalId,
    dataset: "slovenia_nap_parking_table",
    datasetVersion: null,
    sourceType: "official_nap",
  };

  const sourceEntry = {
    ...source,
    sourceUpdatedAt: recordVersion || null,
    importedAt,
  };

  const data: Record<string, unknown> = {
    name,
    latitude,
    longitude,
    geohash: encodeGeohash(latitude, longitude),
    countryCode: "SI",
    facilityType: "parking",
    capacityGroups: parseCapacityGroups(record),

    services: {
      toilets: equipmentAvailability(record, ["toilet"]),
      showers: equipmentAvailability(record, ["shower"]),
      restaurant: serviceAvailability(record, ["restaurant"]),
      fuel: serviceAvailability(record, ["fuel", "fillingStation"]),
      security: serviceAvailability(record, ["parkingSecurity"]),
      wifi: equipmentAvailability(record, ["internetWireless"]),
      cashMachine: equipmentAvailability(record, ["cashMachine"]),
      publicPhone: equipmentAvailability(record, ["publicPhone"]),
      dumpingStation: equipmentAvailability(record, ["dumpingStation"]),
      playground: equipmentAvailability(record, ["playground"]),
      electricity: serviceAvailability(record, ["electricity"]),
      water: serviceAvailability(record, ["water"]),
    },

    source,
    sources: [sourceEntry],

    verification: {
      status: "unverified",
      verified: false,
      verifiedAt: null,
      verifiedBy: null,
    },

    napRecordVersion: recordVersion || null,
  };

  return {documentId, data};
}

async function main(): Promise<void> {
  const inputArgument = process.argv[2];
  const outputArgument = process.argv[3];

  if (!inputArgument || !outputArgument) {
    throw new Error(
      "Usage: node parse_slovenia_nap_xml.js <input.xml> <output.jsonl>",
    );
  }

  const inputPath = resolve(inputArgument);
  const outputPath = resolve(outputArgument);

  const xml = await readFile(inputPath, "utf8");
  const parsed = parser.parse(xml) as XmlNode;

  const records = findAll(parsed, "parkingRecord");

  if (records.length === 0) {
    throw new Error("No parkingRecord elements found in the XML.");
  }

  const importedAt = new Date().toISOString();
  const documentIds = new Set<string>();
  const sourceIds = new Set<string>();

  const mapped = records.map((record) =>
    mapRecord(record, importedAt)
  );

  for (const item of mapped) {
    if (documentIds.has(item.documentId)) {
      throw new Error(`Duplicate document ID: ${item.documentId}`);
    }

    documentIds.add(item.documentId);

    const sourceId = String(
      (item.data.source as Record<string, unknown>).sourceId,
    );

    if (sourceIds.has(sourceId)) {
      throw new Error(`Duplicate NAP source ID: ${sourceId}`);
    }

    sourceIds.add(sourceId);
  }

  await mkdir(dirname(outputPath), {recursive: true});

  const jsonl = mapped
    .map((item) => JSON.stringify(item))
    .join("\n") + "\n";

  await writeFile(outputPath, jsonl, "utf8");

  console.log("Slovenia NAP XML dry-run completed.");
  console.log(`Input records: ${records.length}`);
  console.log(`Mapped records: ${mapped.length}`);
  console.log(`Unique document IDs: ${documentIds.size}`);
  console.log(`Output: ${outputPath}`);
  console.log("Firestore writes: NONE");
}

void main().catch((error: unknown) => {
  console.error("Slovenia NAP XML processing failed.");

  if (error instanceof Error) {
    console.error(error.message);
  } else {
    console.error(error);
  }

  process.exitCode = 1;
});



