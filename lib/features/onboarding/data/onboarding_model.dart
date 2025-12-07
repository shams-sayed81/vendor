import 'package:flutter/widgets.dart';

class OnboardingModel {
  final IconData icon;
  final String title;
  final String subTitle;
  final List<Color> colors;

  OnboardingModel({
    required this.icon,
    required this.title,
    required this.subTitle,
    required this.colors
  });
}
