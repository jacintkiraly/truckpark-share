import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../localization/generated/app_localizations.dart';
import '../../../map/models/driver_location.dart';
import '../../domain/entities/parking_spot.dart';
import '../../domain/enums/parking_facility_type.dart';
import '../../domain/enums/parking_service_availability.dart';
import '../../domain/enums/parking_source_reliability.dart';
import '../../domain/enums/parking_truck_confidence.dart';
import '../../domain/enums/parking_verification_status.dart';

class ParkingCard extends StatelessWidget {
  const ParkingCard({
    super.key,
    required this.parkingSpot,
    this.driverLocation,
    this.onEdit,
    this.parkingSessionAction,
  });

  final ParkingSpot parkingSpot;
  final DriverLocation? driverLocation;
  final VoidCallback? onEdit;
  final Widget? parkingSessionAction;

  String _verificationStatusLabel(
    ParkingVerificationStatus status,
    AppLocalizations l10n,
  ) {
    switch (status) {
      case ParkingVerificationStatus.unverified:
        return l10n.parkingVerificationUnverified;
      case ParkingVerificationStatus.communityUpdated:
        return l10n.parkingVerificationCommunityUpdated;
      case ParkingVerificationStatus.driverConfirmed:
        return l10n.parkingVerificationDriverConfirmed;
      case ParkingVerificationStatus.operatorConfirmed:
        return l10n.parkingVerificationOperatorConfirmed;
      case ParkingVerificationStatus.legacyVerified:
        return l10n.parkingVerificationLegacyVerified;
    }
  }

  IconData _verificationStatusIcon(ParkingVerificationStatus status) {
    switch (status) {
      case ParkingVerificationStatus.unverified:
        return Icons.help_outline;
      case ParkingVerificationStatus.communityUpdated:
        return Icons.groups_outlined;
      case ParkingVerificationStatus.driverConfirmed:
        return Icons.verified_user_outlined;
      case ParkingVerificationStatus.operatorConfirmed:
        return Icons.business_outlined;
      case ParkingVerificationStatus.legacyVerified:
        return Icons.verified_outlined;
    }
  }

  String _facilityTypeLabel(ParkingFacilityType type) {
    switch (type) {
      case ParkingFacilityType.parking:
        return 'Parking';
      case ParkingFacilityType.fueling:
        return 'Fueling';
      case ParkingFacilityType.restArea:
        return 'Rest Area';
      case ParkingFacilityType.truckStopAndRestArea:
        return 'Truck Stop / Rest Area';
      case ParkingFacilityType.fuelingAndTruckStop:
        return 'Fueling / Truck Stop';
      case ParkingFacilityType.parkingAndRestArea:
        return 'Parking / Rest Area';
    }
  }

  String _sourceReliabilityLabel(ParkingSourceReliability reliability) {
    switch (reliability) {
      case ParkingSourceReliability.officialAuthority:
        return 'Official authority';
      case ParkingSourceReliability.parkingOperator:
        return 'Parking operator';
      case ParkingSourceReliability.commercialDatabase:
        return 'Commercial database';
      case ParkingSourceReliability.community:
        return 'Community source';
      case ParkingSourceReliability.researchDataset:
        return 'Research dataset';
      case ParkingSourceReliability.unknown:
        return 'Unknown source reliability';
    }
  }

  IconData _sourceReliabilityIcon(ParkingSourceReliability reliability) {
    switch (reliability) {
      case ParkingSourceReliability.officialAuthority:
        return Icons.account_balance_outlined;
      case ParkingSourceReliability.parkingOperator:
        return Icons.business_outlined;
      case ParkingSourceReliability.commercialDatabase:
        return Icons.storage_outlined;
      case ParkingSourceReliability.community:
        return Icons.groups_outlined;
      case ParkingSourceReliability.researchDataset:
        return Icons.science_outlined;
      case ParkingSourceReliability.unknown:
        return Icons.help_outline;
    }
  }

  String _truckConfidenceLabel(ParkingTruckConfidence confidence) {
    switch (confidence) {
      case ParkingTruckConfidence.low:
        return 'Low';
      case ParkingTruckConfidence.medium:
        return 'Medium';
      case ParkingTruckConfidence.high:
        return 'High';
    }
  }

  IconData _truckConfidenceIcon(ParkingTruckConfidence confidence) {
    switch (confidence) {
      case ParkingTruckConfidence.low:
        return Icons.warning_amber_outlined;
      case ParkingTruckConfidence.medium:
        return Icons.local_shipping_outlined;
      case ParkingTruckConfidence.high:
        return Icons.check_circle_outline;
    }
  }

  Color _truckConfidenceColor(
    ParkingTruckConfidence confidence,
    ColorScheme colorScheme,
  ) {
    switch (confidence) {
      case ParkingTruckConfidence.low:
        return colorScheme.error;
      case ParkingTruckConfidence.medium:
        return colorScheme.tertiary;
      case ParkingTruckConfidence.high:
        return colorScheme.primary;
    }
  }

  Widget _verificationChip(AppLocalizations l10n) {
    final status = parkingSpot.verification.status;

    return Chip(
      avatar: Icon(_verificationStatusIcon(status), size: 18),
      label: Text(_verificationStatusLabel(status, l10n)),
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  Widget _serviceChip({required IconData icon, required String label}) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Chip(
        avatar: Icon(icon, size: 16),
        label: Text(label),
        visualDensity: VisualDensity.compact,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }

  Widget _informationRow({
    required IconData icon,
    required String label,
    required String value,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(value, style: TextStyle(color: color)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _reliabilitySection(BuildContext context) {
    final source = parkingSpot.source;
    final confidence = parkingSpot.truckParkingConfidence;

    final rows = <Widget>[
      _informationRow(
        icon: _sourceReliabilityIcon(source.reliability),
        label: 'Data source',
        value:
            '${source.provider} '
            '(${_sourceReliabilityLabel(source.reliability)})',
      ),
    ];

    if (confidence != null) {
      rows.add(
        _informationRow(
          icon: _truckConfidenceIcon(confidence),
          label: 'Truck parking confidence',
          value: _truckConfidenceLabel(confidence),
          color: _truckConfidenceColor(
            confidence,
            Theme.of(context).colorScheme,
          ),
        ),
      );
    }

    if (parkingSpot.safeAndSecureTruckParkingArea != null) {
      rows.add(
        _informationRow(
          icon: parkingSpot.safeAndSecureTruckParkingArea!
              ? Icons.shield_outlined
              : Icons.help_outline,
          label: 'Safe and secure truck parking',
          value: parkingSpot.safeAndSecureTruckParkingArea!
              ? 'Confirmed'
              : 'Not confirmed',
        ),
      );
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: rows);
  }

  Future<void> _openNavigation() async {
    final destinationLatitude = parkingSpot.location.latitude;
    final destinationLongitude = parkingSpot.location.longitude;

    final destination = '$destinationLatitude,$destinationLongitude';

    final String url;

    if (driverLocation != null) {
      final origin =
          '${driverLocation!.latitude},'
          '${driverLocation!.longitude}';

      url =
          'https://www.google.com/maps/dir/'
          '?api=1'
          '&origin=$origin'
          '&destination=$destination'
          '&travelmode=driving';
    } else {
      url =
          'https://www.google.com/maps/dir/'
          '?api=1'
          '&destination=$destination'
          '&travelmode=driving';
    }

    final uri = Uri.parse(url);

    if (!await launchUrl(uri, webOnlyWindowName: '_blank')) {
      throw Exception('Could not open Google Maps.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final services = parkingSpot.services;

    final hasServices =
        services.toilets == ParkingServiceAvailability.available ||
        services.showers == ParkingServiceAvailability.available ||
        services.restaurant == ParkingServiceAvailability.available ||
        services.fuel == ParkingServiceAvailability.available ||
        services.security == ParkingServiceAvailability.available ||
        services.wifi == ParkingServiceAvailability.available ||
        services.electricity == ParkingServiceAvailability.available ||
        services.water == ParkingServiceAvailability.available;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Icon(Icons.local_parking, size: 28),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    parkingSpot.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: _verificationChip(l10n),
            ),
            const SizedBox(height: 8),
            Text(
              _facilityTypeLabel(parkingSpot.facilityType),
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            if (parkingSpot.countryCode != 'XX') ...[
              const SizedBox(height: 4),
              Text(
                parkingSpot.countryCode,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            const SizedBox(height: 10),
            const Divider(height: 1),
            const SizedBox(height: 10),
            _reliabilitySection(context),
            if (hasServices) ...[
              const SizedBox(height: 10),
              const Divider(height: 1),
              const SizedBox(height: 8),
              Wrap(
                children: [
                  if (services.toilets == ParkingServiceAvailability.available)
                    _serviceChip(
                      icon: Icons.wc,
                      label: l10n.parkingServiceToilets,
                    ),
                  if (services.showers == ParkingServiceAvailability.available)
                    _serviceChip(
                      icon: Icons.shower,
                      label: l10n.parkingServiceShowers,
                    ),
                  if (services.restaurant ==
                      ParkingServiceAvailability.available)
                    _serviceChip(
                      icon: Icons.restaurant,
                      label: l10n.parkingServiceRestaurant,
                    ),
                  if (services.fuel == ParkingServiceAvailability.available)
                    _serviceChip(
                      icon: Icons.local_gas_station,
                      label: l10n.parkingServiceFuel,
                    ),
                  if (services.security == ParkingServiceAvailability.available)
                    _serviceChip(
                      icon: Icons.security,
                      label: l10n.parkingServiceSecurity,
                    ),
                  if (services.wifi == ParkingServiceAvailability.available)
                    _serviceChip(
                      icon: Icons.wifi,
                      label: l10n.parkingServiceWifi,
                    ),
                  if (services.electricity ==
                      ParkingServiceAvailability.available)
                    _serviceChip(
                      icon: Icons.ev_station,
                      label: l10n.parkingServiceElectricity,
                    ),
                  if (services.water == ParkingServiceAvailability.available)
                    _serviceChip(
                      icon: Icons.water_drop,
                      label: l10n.parkingServiceWater,
                    ),
                ],
              ),
            ],
            if (parkingSessionAction != null) ...[
              const SizedBox(height: 12),
              parkingSessionAction!,
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                if (onEdit != null) ...[
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onEdit,
                      icon: const Icon(Icons.edit_outlined),
                      label: Text(l10n.edit),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _openNavigation,
                    icon: const Icon(Icons.navigation),
                    label: Text(l10n.parkingNavigate),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
