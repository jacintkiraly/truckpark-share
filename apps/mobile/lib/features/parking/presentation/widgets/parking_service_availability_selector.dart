import 'package:flutter/material.dart';

import '../../../../localization/generated/app_localizations.dart';
import '../../domain/enums/parking_service_availability.dart';

class ParkingServiceAvailabilitySelector extends StatelessWidget {
  const ParkingServiceAvailabilitySelector({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.icon,
    this.enabled = true,
  });

  final String title;
  final ParkingServiceAvailability value;
  final ValueChanged<ParkingServiceAvailability> onChanged;
  final IconData? icon;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return DropdownButtonFormField<ParkingServiceAvailability>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: title,
        prefixIcon: icon == null ? null : Icon(icon),
        border: const OutlineInputBorder(),
        isDense: true,
      ),
      items: [
        DropdownMenuItem(
          value: ParkingServiceAvailability.available,
          child: Text(l10n.parkingServiceAvailable),
        ),
        DropdownMenuItem(
          value: ParkingServiceAvailability.unavailable,
          child: Text(l10n.parkingServiceUnavailable),
        ),
        DropdownMenuItem(
          value: ParkingServiceAvailability.unknown,
          child: Text(l10n.parkingServiceUnknown),
        ),
      ],
      onChanged: enabled
          ? (newValue) {
              if (newValue != null) {
                onChanged(newValue);
              }
            }
          : null,
    );
  }
}
