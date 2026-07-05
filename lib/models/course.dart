import 'package:flutter/material.dart';

class Course {
  final String name;
  final String duration;
  final String description;
  final IconData icon;
  final String level;
  final double rating;
  final int reviews;
  final String category;
  final Color? backgroundColor;
  final bool isDarkText;
  final double? progress;

  Course({
    required this.name,
    required this.duration,
    required this.description,
    required this.icon,
    required this.level,
    required this.rating,
    required this.reviews,
    required this.category,
    this.backgroundColor,
    this.isDarkText = true,
    this.progress,
  });
}
