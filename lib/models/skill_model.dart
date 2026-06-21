import 'package:flutter/material.dart';

class SkillModel {
  final String id;
  final String title;
  final String description;
  final String category; // Attacker, Midfielder, etc.
  final IconData icon;
  final Color iconColor;
  final List<SkillLevel> levels;

  SkillModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.icon,
    required this.iconColor,
    required this.levels,
  });
}

class SkillLevel {
  final int levelNumber;
  final String title;
  final String description;
  final List<String> videoIds; // YouTube Video IDs
  final int requiredCompletionForUnlock; // Percentage, e.g., 80

  SkillLevel({
    required this.levelNumber,
    required this.title,
    required this.description,
    required this.videoIds,
    this.requiredCompletionForUnlock = 80,
  });
}
