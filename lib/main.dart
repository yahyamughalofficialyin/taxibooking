import 'package:flutter/material.dart';
import 'package:ridebooking/screens/auth/login_screen.dart';
import 'package:ridebooking/screens/auth/otp_screen.dart';
import 'package:ridebooking/screens/home/home.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const RideBookingApp());
}

class RideBookingApp extends StatelessWidget {
  const RideBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RideBooking',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Follows system theme
      home: const SplashScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/otp': (context) => OtpScreen(
          phoneNumber: ModalRoute.of(context)!.settings.arguments as String,
        ),
        '/home': (context) => const HomeScreen(), // Your existing HomeScreen
      },
    );
  }
}
