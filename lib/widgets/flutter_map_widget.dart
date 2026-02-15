import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as latlong2;

/// Free Flutter Map widget using OpenStreetMap
class FlutterMapWidget extends StatelessWidget {
  final latlong2.LatLng initialCenter;
  final double initialZoom;
  final List<latlong2.LatLng> routePoints; // For route polyline
  final Function(MapController)? onMapCreated;

  const FlutterMapWidget({
    super.key,
    required this.initialCenter,
    required this.initialZoom,
    this.routePoints = const [],
    this.onMapCreated,
  });

  @override
  Widget build(BuildContext context) {
    final mapController = MapController();
    final theme = Theme.of(context);

    // Call onMapCreated after the map is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      onMapCreated?.call(mapController);
    });

    return FlutterMap(
  mapController: mapController,
  options: MapOptions(
    initialCenter: initialCenter,
    initialZoom: initialZoom,
    maxZoom: 19,
    minZoom: 3,
  ),
  children: [
    TileLayer(
      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
      userAgentPackageName: 'com.example.ridebooking',
    ),
    MarkerLayer(
      markers: [
        Marker(
          point: initialCenter,
          width: 80,
          height: 80,
          child: Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white,
                width: 3,
              ),
            ),
            child: const Icon(
              Icons.navigation,
              color: Colors.white,
              size: 30,
            ),
          ),
        ),
      ],
    ),
  ],
);
  }
}