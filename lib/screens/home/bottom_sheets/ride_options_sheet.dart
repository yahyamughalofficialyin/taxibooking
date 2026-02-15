import 'package:flutter/material.dart';
import '../widgets/ride_option_card.dart';
import 'fare_estimate_sheet.dart';

class RideOptionsSheet extends StatefulWidget {
  const RideOptionsSheet({super.key});

  @override
  State<RideOptionsSheet> createState() => _RideOptionsSheetState();
}

class _RideOptionsSheetState extends State<RideOptionsSheet> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _rideOptions = [
    {
      'title': 'Bike',
      'subtitle': 'Fast & Affordable',
      'price': '\$5-8',
      'icon': Icons.motorcycle_rounded,
    },
    {
      'title': 'Car',
      'subtitle': 'Comfortable Ride',
      'price': '\$12-18',
      'icon': Icons.directions_car_rounded,
    },
    {
      'title': 'Premium',
      'subtitle': 'Luxury Experience',
      'price': '\$25-35',
      'icon': Icons.airport_shuttle_rounded,
    },
  ];

  void _onNextPressed() {
    Navigator.pop(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const FareEstimateSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      height: size.height * 0.6,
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
          
          // Make the content scrollable
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.all(size.width * 0.05),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Choose Ride',
                      style: theme.textTheme.displayMedium?.copyWith(
                        fontSize: size.width * 0.06,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    SizedBox(height: size.height * 0.02),
                    
                    Text(
                      '123 Market St → 456 Mission St',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDark
                            ? Colors.white.withOpacity(0.5)
                            : Colors.black.withOpacity(0.5),
                      ),
                    ),
                    
                    SizedBox(height: size.height * 0.03),
                    
                    // Ride Options List
                    ...List.generate(_rideOptions.length, (index) {
                      final option = _rideOptions[index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: size.height * 0.02),
                        child: RideOptionCard(
                          title: option['title'],
                          subtitle: option['subtitle'],
                          price: option['price'],
                          icon: option['icon'],
                          isSelected: _selectedIndex == index,
                          onTap: () {
                            setState(() {
                              _selectedIndex = index;
                            });
                          },
                        ),
                      );
                    }),
                    
                    SizedBox(height: size.height * 0.03),
                    
                    // Next Button
                    SizedBox(
                      width: double.infinity,
                      height: size.height * 0.06,
                      child: ElevatedButton(
                        onPressed: _onNextPressed,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.colorScheme.primary,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(size.width * 0.03),
                          ),
                        ),
                        child: Text(
                          'Continue',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    
                    // Add bottom padding for better scrolling experience
                    SizedBox(height: size.height * 0.02),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}