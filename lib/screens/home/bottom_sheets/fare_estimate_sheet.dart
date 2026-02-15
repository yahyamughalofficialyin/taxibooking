import 'package:flutter/material.dart';
import 'confirm_ride_sheet.dart';

class FareEstimateSheet extends StatelessWidget {
  const FareEstimateSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      height: size.height * 0.5,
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
          
          // Make content scrollable
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.all(size.width * 0.05),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Fare Estimate',
                      style: theme.textTheme.displayMedium?.copyWith(
                        fontSize: size.width * 0.06,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    SizedBox(height: size.height * 0.03),
                    
                    // Fare Details
                    Container(
                      padding: EdgeInsets.all(size.width * 0.05),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(size.width * 0.04),
                      ),
                      child: Column(
                        children: [
                          _buildFareRow(context, 'Base Fare', '\$5.00'),
                          SizedBox(height: size.height * 0.02),
                          _buildFareRow(context, 'Distance (5.2 km)', '\$8.50'),
                          SizedBox(height: size.height * 0.02),
                          _buildFareRow(context, 'Time (12 min)', '\$3.00'),
                          SizedBox(height: size.height * 0.02),
                          Divider(color: isDark ? Colors.white.withOpacity(0.2) : Colors.black.withOpacity(0.1)),
                          SizedBox(height: size.height * 0.02),
                          _buildFareRow(context, 'Total', '\$16.50', isTotal: true),
                        ],
                      ),
                    ),
                    
                    SizedBox(height: size.height * 0.03),
                    
                    // Confirm Button
                    SizedBox(
                      width: double.infinity,
                      height: size.height * 0.06,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (context) => const ConfirmRideSheet(),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.colorScheme.primary,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(size.width * 0.03),
                          ),
                        ),
                        child: Text(
                          'Confirm Fare',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    
                    // Add bottom padding for better scrolling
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

  Widget _buildFareRow(BuildContext context, String label, String amount, {bool isTotal = false}) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          amount,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: isTotal ? theme.colorScheme.primary : null,
          ),
        ),
      ],
    );
  }
}