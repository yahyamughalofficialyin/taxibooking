import 'package:flutter/material.dart';

/// Animated page indicator dots for onboarding
class DotIndicator extends StatelessWidget {
  final int currentIndex;
  final int totalCount;
  final Color activeColor;
  final Color inactiveColor;

  const DotIndicator({
    super.key,
    required this.currentIndex,
    required this.totalCount,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(totalCount, (index) {
        final isActive = currentIndex == index;
        
        // Use AnimatedContainer with consistent decoration type
        // Always use rectangle shape with appropriate border radius
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.01,
          ),
          width: isActive 
              ? MediaQuery.of(context).size.width * 0.06 
              : MediaQuery.of(context).size.width * 0.02,
          height: MediaQuery.of(context).size.width * 0.02,
          decoration: BoxDecoration(
            color: isActive ? activeColor : inactiveColor.withOpacity(0.3),
            // Always use rectangle shape with border radius
            // For inactive dots, make the border radius half of width/height to make it circular
            borderRadius: BorderRadius.circular(
              isActive 
                  ? MediaQuery.of(context).size.width * 0.01
                  : MediaQuery.of(context).size.width * 0.01, // This will make inactive dots circular if width == height
            ),
          ),
        );
      }),
    );
  }
}