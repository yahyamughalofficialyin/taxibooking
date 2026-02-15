import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'onboarding/onboarding_screen.dart';
import 'auth/login_screen.dart';

/// Splash Screen Widget with fade animations
/// Navigates to Onboarding or Login based on completion status
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _loadingOpacityAnimation;

  @override
  void initState() {
    super.initState();
    
    // Initialize fade animation controller
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    // Main content fade animation
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );

    // Loading indicator fade animation
    _loadingOpacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: const Interval(0.5, 1.0, curve: Curves.easeIn),
      ),
    );

    // Start fade animation
    _fadeController.forward();

    // Navigate to next screen after delay
    Timer(const Duration(milliseconds: 2500), _navigateToNext);
  }

  /// Navigates to appropriate screen based on onboarding completion status
  Future<void> _navigateToNext() async {
    if (!mounted) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      final onboardingCompleted = prefs.getBool('onboarding_completed') ?? false;

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => 
              onboardingCompleted 
                  ? const LoginScreen() 
                  : const OnboardingScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = 0.0;
            const end = 1.0;
            const curve = Curves.easeInOut;

            var tween = Tween(begin: begin, end: end)
                .chain(CurveTween(curve: curve));
            var fadeAnimation = animation.drive(tween);

            return FadeTransition(
              opacity: fadeAnimation,
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 500),
        ),
      );
    } catch (e) {
      // Handle error gracefully - navigate to onboarding as fallback
      debugPrint('Error reading preferences: $e');
      if (!mounted) return;
      
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => 
              const OnboardingScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 500),
        ),
      );
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        color: theme.scaffoldBackgroundColor,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App Logo Container
              Container(
                width: size.width * 0.3,
                height: size.width * 0.3,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.directions_car_rounded,
                  size: size.width * 0.15,
                  color: theme.colorScheme.primary,
                ),
              ),
              
              SizedBox(height: size.height * 0.02),
              
              // App Name
              Text(
                'RideBooking',
                style: theme.textTheme.displayMedium?.copyWith(
                  fontSize: size.width * 0.08,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.black,
                  letterSpacing: -0.5,
                ),
              ),
              
              // Tagline
              Padding(
                padding: EdgeInsets.only(top: size.height * 0.005),
                child: Text(
                  'Your Ride, Your Way',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontSize: size.width * 0.04,
                    color: isDarkMode 
                        ? Colors.white.withOpacity(0.7) 
                        : Colors.black.withOpacity(0.5),
                  ),
                ),
              ),
              
              SizedBox(height: size.height * 0.05),
              
              // Animated Loading Indicator
              FadeTransition(
                opacity: _loadingOpacityAnimation,
                child: Column(
                  children: [
                    SizedBox(
                      width: size.width * 0.12,
                      height: size.width * 0.12,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          theme.colorScheme.primary,
                        ),
                        strokeWidth: 3.0,
                      ),
                    ),
                    SizedBox(height: size.height * 0.02),
                    Text(
                      'Finding your ride...',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: size.width * 0.035,
                        color: isDarkMode 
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
      ),
    );
  }
}