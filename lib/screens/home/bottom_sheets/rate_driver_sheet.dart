import 'package:flutter/material.dart';

class RateDriverSheet extends StatefulWidget {
  const RateDriverSheet({super.key});

  @override
  State<RateDriverSheet> createState() => _RateDriverSheetState();
}

class _RateDriverSheetState extends State<RateDriverSheet> {
  int _rating = 0;
  final TextEditingController _feedbackController = TextEditingController();

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _submitRating() {
    // Close all bottom sheets and return to home
    Navigator.popUntil(context, (route) => route.isFirst);
    
    // Show thank you message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Thank you for your feedback!'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        margin: EdgeInsets.all(MediaQuery.of(context).size.width * 0.05),
      ),
    );
  }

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
                  children: [
                    Text(
                      'Rate Your Driver',
                      style: theme.textTheme.displayMedium?.copyWith(
                        fontSize: size.width * 0.06,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    SizedBox(height: size.height * 0.03),
                    
                    // Driver Image Placeholder
                    Container(
                      width: size.width * 0.2,
                      height: size.width * 0.2,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.colorScheme.primary.withOpacity(0.1),
                      ),
                      child: Icon(
                        Icons.person_rounded,
                        size: size.width * 0.1,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    
                    SizedBox(height: size.height * 0.02),
                    
                    Text(
                      'Michael',
                      style: theme.textTheme.headlineMedium,
                    ),
                    
                    SizedBox(height: size.height * 0.03),
                    
                    // Star Rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _rating = index + 1;
                            });
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: size.width * 0.01),
                            child: Icon(
                              index < _rating ? Icons.star_rounded : Icons.star_border_rounded,
                              size: size.width * 0.08,
                              color: index < _rating ? theme.colorScheme.primary : null,
                            ),
                          ),
                        );
                      }),
                    ),
                    
                    SizedBox(height: size.height * 0.03),
                    
                    // Feedback TextField
                    TextField(
                      controller: _feedbackController,
                      maxLines: 2,
                      decoration: InputDecoration(
                        hintText: 'Share your experience (optional)',
                        hintStyle: theme.textTheme.bodyMedium?.copyWith(
                          color: isDark
                              ? Colors.white.withOpacity(0.3)
                              : Colors.black.withOpacity(0.3),
                        ),
                        filled: true,
                        fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.05),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(size.width * 0.03),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    
                    SizedBox(height: size.height * 0.03),
                    
                    // Submit Button
                    SizedBox(
                      width: double.infinity,
                      height: size.height * 0.06,
                      child: ElevatedButton(
                        onPressed: _rating > 0 ? _submitRating : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.colorScheme.primary,
                          foregroundColor: Colors.black,
                          disabledBackgroundColor: isDark
                              ? Colors.white.withOpacity(0.1)
                              : Colors.grey.withOpacity(0.3),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(size.width * 0.03),
                          ),
                        ),
                        child: Text(
                          'Submit Rating',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: _rating > 0 ? Colors.black : isDark ? Colors.white.withOpacity(0.3) : Colors.black.withOpacity(0.3),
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
}