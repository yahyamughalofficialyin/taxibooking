import 'package:flutter/material.dart';
import 'ride_options_sheet.dart';

class SearchDestinationSheet extends StatefulWidget {
  const SearchDestinationSheet({super.key});

  @override
  State<SearchDestinationSheet> createState() => _SearchDestinationSheetState();
}

class _SearchDestinationSheetState extends State<SearchDestinationSheet> {
  final TextEditingController _pickupController = TextEditingController(text: 'Current Location');
  final TextEditingController _destinationController = TextEditingController();
  final FocusNode _destinationFocus = FocusNode();

  final List<Map<String, String>> _recentPlaces = const [
    {'name': 'Work', 'address': '123 Market St'},
    {'name': 'Gym', 'address': '456 Fitness Ave'},
    {'name': 'Home', 'address': '789 Residential Blvd'},
  ];

  @override
  void dispose() {
    _pickupController.dispose();
    _destinationController.dispose();
    _destinationFocus.dispose();
    super.dispose();
  }

  void _onDestinationSelected() {
    if (_destinationController.text.isNotEmpty) {
      Navigator.pop(context);
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => const RideOptionsSheet(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      height: size.height * 0.7,
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(size.width * 0.08),
        ),
      ),
      child: Column(
        children: [
          // Drag Handle
          Container(
            margin: EdgeInsets.only(top: size.height * 0.01),
            width: size.width * 0.15,
            height: 5,
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.3) : Colors.black.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          
          Padding(
            padding: EdgeInsets.all(size.width * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Where to?',
                  style: theme.textTheme.displayMedium?.copyWith(
                    fontSize: size.width * 0.06,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                
                SizedBox(height: size.height * 0.03),
                
                // Pickup Field
                Container(
                  padding: EdgeInsets.all(size.width * 0.03),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(size.width * 0.03),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.circle_rounded,
                        color: theme.colorScheme.primary,
                        size: size.width * 0.04,
                      ),
                      SizedBox(width: size.width * 0.03),
                      Expanded(
                        child: Text(
                          _pickupController.text,
                          style: theme.textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(height: size.height * 0.02),
                
                // Destination Field
                Container(
                  padding: EdgeInsets.all(size.width * 0.03),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(size.width * 0.03),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: Colors.red,
                        size: size.width * 0.04,
                      ),
                      SizedBox(width: size.width * 0.03),
                      Expanded(
                        child: TextField(
                          controller: _destinationController,
                          focusNode: _destinationFocus,
                          decoration: InputDecoration(
                            hintText: 'Enter destination',
                            hintStyle: theme.textTheme.bodyLarge?.copyWith(
                              color: isDark
                                  ? Colors.white.withOpacity(0.3)
                                  : Colors.black.withOpacity(0.3),
                            ),
                            border: InputBorder.none,
                            isDense: true,
                          ),
                          style: theme.textTheme.bodyLarge,
                          onSubmitted: (_) => _onDestinationSelected(),
                        ),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(height: size.height * 0.03),
                
                // Recent Places
                Text(
                  'Recent Places',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                
                SizedBox(height: size.height * 0.02),
                
                ..._recentPlaces.map((place) => GestureDetector(
                  onTap: () {
                    _destinationController.text = place['address']!;
                    _onDestinationSelected();
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: size.height * 0.02),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(size.width * 0.02),
                          decoration: BoxDecoration(
                            color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.05),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.history_rounded,
                            color: isDark ? Colors.white : Colors.black,
                            size: size.width * 0.05,
                          ),
                        ),
                        SizedBox(width: size.width * 0.03),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                place['name']!,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                place['address']!,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: isDark
                                      ? Colors.white.withOpacity(0.5)
                                      : Colors.black.withOpacity(0.5),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}