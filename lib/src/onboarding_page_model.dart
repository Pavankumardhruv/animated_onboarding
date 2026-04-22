import 'package:flutter/material.dart';

class OnboardingPageModel {
  final String title;
  final String description;
  final Widget? image;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? titleColor;
  final Color? descriptionColor;

  const OnboardingPageModel({
    required this.title,
    required this.description,
    this.image,
    this.icon,
    this.backgroundColor,
    this.titleColor,
    this.descriptionColor,
  }) : assert(
         image != null || icon != null,
         'Either image or icon must be provided',
       );
}
