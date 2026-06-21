import 'package:flutter/material.dart';

class AchievementModel {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  AchievementModel({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

final List<AchievementModel> appAchievements = [
  AchievementModel(
    id: 'first_step',
    title: 'First Step',
    description: 'Complete your first training video.',
    icon: Icons.directions_walk,
    color: Colors.blue,
  ),
  AchievementModel(
    id: 'level_master',
    title: 'Level Master',
    description: 'Complete a full skill level.',
    icon: Icons.star,
    color: Colors.amber,
  ),
  AchievementModel(
    id: 'attacker_novice',
    title: 'Attacker Novice',
    description: 'Start training an Attacker skill.',
    icon: Icons.sports_soccer,
    color: Colors.red,
  ),
  AchievementModel(
    id: 'midfielder_novice',
    title: 'Midfield Maestro',
    description: 'Start training a Midfielder skill.',
    icon: Icons.all_inclusive,
    color: Colors.green,
  ),
   AchievementModel(
    id: 'defender_novice',
    title: 'The Wall',
    description: 'Start training a Defender skill.',
    icon: Icons.shield,
    color: Colors.blueGrey,
  ),
];
