import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart' as latlong;
import 'package:flutter_map/flutter_map.dart';
import 'bottom_sheets/search_destination_sheet.dart';

/// Main Home Screen with Flutter Map background
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const latlong.LatLng _initialCenter = latlong.LatLng(37.7749, -122.4194);
  static const double _initialZoom = 14.5;
  
  late MapController _mapController;
  final List<Marker> _markers = [];

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _addSampleMarker();
  }

  void _addSampleMarker() {
    _markers.clear();
    _markers.add(
      Marker(
        point: const latlong.LatLng(37.7749, -122.4194),
        width: 40,
        height: 40,
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.location_on,
            color: Colors.white,
            size: 24,
          ),
        ),
      ),
    );
  }

  Future<void> _showSearchDestinationSheet() async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const SearchDestinationSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);

    return Scaffold(
      body: Stack(
        children: [
          // Flutter Map - Updated with correct parameter names
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _initialCenter,  // Changed from 'center' to 'initialCenter'
              initialZoom: _initialZoom,      // Changed from 'zoom' to 'initialZoom'
              maxZoom: 19,
              minZoom: 3,
              onMapReady: () {
                // Map is ready
              },
            ),
            children: [
              // OpenStreetMap tile layer (free)
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.ridebooking',
              ),
              
              // Optional: Add a dark mode tile layer for dark theme
              if (theme.brightness == Brightness.dark)
                TileLayer(
                  urlTemplate: 'https://tiles.stadiamaps.com/tiles/alidade_smooth_dark/{z}/{x}/{y}{r}.png',
                  userAgentPackageName: 'com.example.ridebooking',
                ),

              // Markers layer
              MarkerLayer(
                markers: _markers,
              ),
            ],
          ),

          // Top Bar
          Positioned(
            top: size.height * 0.05,
            left: size.width * 0.05,
            right: size.width * 0.05,
            child: SafeArea(
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.04,
                  vertical: size.height * 0.01,
                ),
                decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(size.width * 0.03),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.menu_rounded,
                      color: theme.colorScheme.primary,
                    ),
                    SizedBox(width: size.width * 0.03),
                    Expanded(
                      child: Text(
                        'Where to?',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.brightness == Brightness.dark
                              ? Colors.white.withOpacity(0.7)
                              : Colors.black.withOpacity(0.5),
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(size.width * 0.02),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.person_rounded,
                        color: theme.colorScheme.primary,
                        size: size.width * 0.05,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom Sheet Handle (opens search)
          Positioned(
            bottom: size.height * 0.03,
            left: size.width * 0.3,
            right: size.width * 0.3,
            child: GestureDetector(
              onTap: _showSearchDestinationSheet,
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: size.height * 0.01,
                ),
                decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(size.width * 0.05),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: size.width * 0.1,
                      height: 4,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Locate me button
          Positioned(
            bottom: size.height * 0.15,
            right: size.width * 0.05,
            child: FloatingActionButton(
              mini: true,
              backgroundColor: theme.scaffoldBackgroundColor,
              onPressed: () {
                // Implement locate me functionality
                // You can use location package to get current position
              },
              child: Icon(
                Icons.my_location,
                color: theme.colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}