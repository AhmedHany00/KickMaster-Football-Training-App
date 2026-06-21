import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/screens/login.dart';
import 'package:flutter_application_1/view_models/auth_view_model.dart';
import 'package:flutter_application_1/screens/profile_setup.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_application_1/data/achievements_data.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthViewModel>(
      builder: (context, authViewModel, child) {
        return Scaffold(
          backgroundColor: const Color(0xFFF9FAFB),
          body: SingleChildScrollView(
            child: Column(
              children: [
                // Custom Header
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 50, 20, 40),
                  decoration: const BoxDecoration(
                    color: Color(0xFF00A859),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  width: double.infinity,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const MyHomePage(),
                                ),
                                (route) => false,
                              );
                            },
                            child: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                          ),
                          const Text(
                            'Profile',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 24), // Spacer
                        ],
                      ),
                      const SizedBox(height: 20),
                      const CircleAvatar(
                        radius: 40,
                        backgroundImage: NetworkImage(
                          'https://i.pravatar.cc/150?img=11',
                        ), 
                        backgroundColor: Colors.white,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        authViewModel.userModel?.fullName ?? 'User',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        authViewModel.userModel?.position ?? 'Player',
                        style: const TextStyle(fontSize: 14, color: Colors.white70),
                      ),
                      const SizedBox(height: 8),
                      // Player Number and Phone
                       Text(
                         "No. ${authViewModel.userModel?.playerNumber ?? '-'}",
                        style: const TextStyle(fontSize: 14, color: Colors.white60),
                      ),
                      Text(
                        authViewModel.userModel?.phoneNumber ?? '',
                        style: const TextStyle(fontSize: 14, color: Colors.white60),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Stats Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildStatCard(
                            '${authViewModel.userModel?.userLevel ?? 1}',
                            'Level',
                            Icons.bolt,
                            Colors.green,
                          ),
                          _buildStatCard(
                            '${authViewModel.userModel?.sessionsCount ?? 0}',
                            'Total Sessions',
                            Icons.emoji_events,
                            Colors.orange,
                          ),
                          _buildStatCard(
                            '${((authViewModel.userModel?.totalMinutes ?? 0) / 60).toStringAsFixed(1)}h',
                            'Hours Trained',
                            Icons.timer,
                            Colors.blue,
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),

                      // Achievements
                      const Text(
                        'Achievements',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: () {
                            // Get User Achievements
                            List<String> earnedIds = authViewModel.userModel?.achievements ?? [];
                            if (earnedIds.isEmpty) {
                              return [
                                Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[200],
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Text('Start training to earn badges!'), // Fixed const
                                )
                              ];
                            }
                            
                            return earnedIds.map((id) {
                               try {
                                 final achievement = appAchievements.firstWhere((a) => a.id == id);
                                 return Padding(
                                   padding: const EdgeInsets.only(right: 15.0),
                                   child: _buildAchievementCard(
                                     achievement.title,
                                     achievement.description,
                                     achievement.icon,
                                     achievement.color.withValues(alpha: 0.1),
                                     achievement.color,
                                   ),
                                 );
                               } catch (e) {
                                 // Dynamic Achievement (Level X)
                                 return Padding(
                                   padding: const EdgeInsets.only(right: 15.0),
                                   child: _buildAchievementCard(
                                     id, 
                                     'Level Up!',
                                     Icons.star,
                                     Colors.orange.withValues(alpha: 0.1),
                                     Colors.orange,
                                   ),
                                 );
                               }
                            }).toList();
                          }(),
                        ),
                      ),

                      const SizedBox(height: 30),
                      
                      // Milestones
                      if ((authViewModel.userModel?.milestones ?? []).isNotEmpty) ...[
                        const Text(
                          'Milestones',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Wrap(
                          spacing: 8.0,
                          runSpacing: 8.0,
                          children: (authViewModel.userModel?.milestones ?? []).map((milestone) {
                            return Chip(
                              avatar: const Icon(Icons.flag, size: 16, color: Colors.white),
                              label: Text(milestone, style: const TextStyle(color: Colors.white)),
                              backgroundColor: const Color(0xFF00A859),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 30),
                      ],

                      // Account Layout
                      const Text(
                        'Account',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      _buildAccountItem(
                        Icons.edit_outlined,
                        'Edit Profile',
                        onTap: () {
                           Navigator.push(
                             context,
                             MaterialPageRoute(
                               builder: (context) => const ProfileSetupScreen(isEditing: true),
                             ),
                           );
                        },
                      ),
                      _buildAccountItem(
                        Icons.notifications_outlined,
                        'Notifications',
                        onTap: () => _showNotificationDialog(context),
                      ),
                      _buildAccountItem(
                        Icons.calendar_today_outlined,
                        'Calendar Sync',
                        onTap: () => _syncCalendar(),
                      ),
                      _buildAccountItem(
                        Icons.upload_outlined,
                        'Export Progress',
                        onTap: () => _exportProgress(context),
                      ),
                      _buildAccountItem(
                        Icons.logout,
                        'Logout',
                        isRed: true,
                        onTap: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                            (route) => false,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showNotificationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Notifications'),
            content: const Text(
              'Notifications are currently enabled for daily reminders.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  Future<void> _syncCalendar() async {
    final Uri calendarUrl = Uri.parse('content://com.android.calendar/time/');
    try {
      if (!await launchUrl(calendarUrl, mode: LaunchMode.externalApplication)) {
        await launchUrl(
          Uri.parse('https://calendar.google.com'),
          mode: LaunchMode.externalApplication,
        );
      }
    } catch (e) {
      debugPrint('Could not launch calendar: $e');
    }
  }

  Future<void> _exportProgress(BuildContext context) async {
    try {
      String csv =
          "Date,Skill,Progress\n2023-11-01,Shooting,70%\n2023-11-02,Passing,80%";
      final directory = await getTemporaryDirectory();
      final path = '${directory.path}/progress_report.csv';
      final file = File(path);
      await file.writeAsString(csv);
      // ignore: deprecated_member_use
      await Share.shareXFiles([XFile(path)], text: 'My Training Progress');
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error exporting: $e')));
    }
  }

  Widget _buildStatCard(
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildAchievementCard(
    String title,
    String subtitle,
    IconData icon,
    Color bgColor,
    Color iconColor,
  ) {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 40,
            color: iconColor,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountItem(
    IconData icon,
    String title, {
    bool isRed = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, color: isRed ? Colors.red : Colors.black87, size: 22),
            const SizedBox(width: 15),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: isRed ? Colors.red : Colors.black87,
              ),
            ),
            const Spacer(),
            if (!isRed)
              const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
