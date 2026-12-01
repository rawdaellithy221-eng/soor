import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';

class LocationMapWidget extends StatefulWidget {
  const LocationMapWidget({
    super.key,
    this.onLocationChanged,
    required this.isExist,
  });

  final ValueChanged<LatLng>? onLocationChanged;
  final bool isExist;
  @override
  State<LocationMapWidget> createState() => _LocationMapWidgetState();
}

class _LocationMapWidgetState extends State<LocationMapWidget> {
  final MapController _mapController = MapController();
  LatLng _center = const LatLng(24.7136, 46.6753);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: _center,
            initialZoom: 13,
            onPositionChanged: (position, hasGesture) {
              if (position.center != null) {
                _center = position.center;
                widget.onLocationChanged?.call(_center);
              }
            },
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.soor',
            ),
          ],
        ),
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  context.l10n.moveMapPin,
                  style: AppTextStyles.textMedium.copyWith(
                    color: Colors.black87,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              const Icon(
                Icons.location_pin,
                size: 40,
                color: AppColors.oceanTeal,
              ),
            ],
          ),
        ),
        if (widget.isExist)
          Positioned(
            bottom: 16,
            right: 16,
            child: FloatingActionButton(
              mini: true,
              backgroundColor: Colors.white,
              onPressed: () {
                _mapController.move(_center, _mapController.camera.zoom);
              },
              child: const Icon(Icons.my_location, color: Colors.black87),
            ),
          ),
      ],
    );
  }
}
