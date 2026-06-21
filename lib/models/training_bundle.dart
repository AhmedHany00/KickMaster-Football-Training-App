import 'package:flutter/material.dart';

class TrainingBundle {
  final String id;
  final String title;
  final String description;
  final String category; // e.g., Midfielder, Attacker
  final IconData? iconData; // Not stored in DB efficiently, mapping needed. Storing string in DB usually.
  final int colorValue; // Store color as int

  TrainingBundle({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.iconData,
    required this.colorValue,
  });

  factory TrainingBundle.fromMap(Map<String, dynamic> data, String documentId) {
    return TrainingBundle(
      id: documentId,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      category: data['category'] ?? 'General',
      colorValue: data['colorValue'] ?? 0xFF000000,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'colorValue': colorValue,
    };
  }
}
