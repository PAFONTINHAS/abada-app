import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';


class DashboardHeaderWidget extends StatelessWidget {
  const DashboardHeaderWidget({
    super.key,
    required this.cityLabel,
    required this.isLoadingLocation,
    required this.onRefreshLocation,
  });

  final String? cityLabel;
  final bool isLoadingLocation;
  final VoidCallback onRefreshLocation;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Acompanhe rodas, eventos e avisos da comunidade",
                style: TextStyle(
                  fontSize: 13,
                  color: ColorConstants.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onRefreshLocation,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: ColorConstants.indigoLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 15,
                  color: ColorConstants.indigoDark,
                ),
                const SizedBox(width: 4),
                Text(
                  isLoadingLocation
                      ? "Buscando..."
                      : (cityLabel ?? "Localização"),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: ColorConstants.indigoDark,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}