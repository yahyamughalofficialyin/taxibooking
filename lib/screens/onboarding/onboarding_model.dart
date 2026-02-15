import 'package:flutter/material.dart';

/// Onboarding data model
class OnboardingPageData {
  final String title;
  final String subtitle;
  final IconData icon;

  const OnboardingPageData({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}