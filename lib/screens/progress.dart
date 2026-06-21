import 'package:flutter/material.dart';
import 'package:flutter_application_1/main.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/view_models/skills_view_model.dart';
import 'package:flutter_application_1/view_models/auth_view_model.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<AuthViewModel, SkillsViewModel>(
      builder: (context, authViewModel, skillsViewModel, child) {
        final user = authViewModel.userModel;
        
        // Weekly Activity Logic
        final today = DateTime.now();
        final todayIndex = today.weekday - 1; // Mon=0, Sun=6
        final hasTrainedToday = user?.lastTrainingDate != null && 
                                user!.lastTrainingDate == today.toIso8601String().split('T')[0];

        return Scaffold(
          backgroundColor: const Color(0xFFF9FAFB),
          body: SingleChildScrollView(
            child: Column(
              children: [
                // Custom Header
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
                  decoration: const BoxDecoration(
                    color: Color(0xFF00A859),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(builder: (context) => const MyHomePage()),
                                (route) => false,
                              );
                            },
                            child: const Icon(Icons.arrow_back, color: Colors.white),
                          ),
                          const SizedBox(width: 15),
                          const Text(
                            'Progress',
                            style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        'Track your PRs and see how you\'re improving',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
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
                        children: [
                          Expanded(
                            child: _buildHeaderStat('Current streak', '0 days', Icons.local_fire_department, Colors.orange),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildHeaderStat(
                                'Sessions this month', 
                                '${user?.sessionsCount ?? 0}', 
                                Icons.show_chart, 
                                Colors.orange
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),

                      // Personal Records
                      const Text(
                        'Personal Records',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 15),
                      _buildRecordCard('Shot power', 'Last: 75 -> 78 km/h', '78 km/h', true),
                      _buildRecordCard('Sprint (no ball)', '30m best: 4.8s', '4.8 s', true),
                      _buildRecordCard('Sprint (with ball)', 'Target: 5.0s', '5.4 s', false), 

                      const SizedBox(height: 30),
                      const Text(
                        'Skill progress',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 15),
                      ...skillsViewModel.allSkills.where((skill) {
                           final progress = skillsViewModel.getProgress(skill.id);
                           return progress.currentLevel > 1 || progress.watchedVideoIds.isNotEmpty;
                      }).map((skill) {
                          final progress = skillsViewModel.getProgress(skill.id);
                          return _buildSkillProgress(
                              skill.title, 
                              progress.currentLevelProgress, 
                              "${(progress.currentLevelProgress * 100).toInt()}%"
                          );
                      }), // If empty, we can show message? Assuming list is fine even if empty (renders nothing)
                      
                      if (!skillsViewModel.allSkills.any((skill) {
                           final progress = skillsViewModel.getProgress(skill.id);
                           return progress.currentLevel > 1 || progress.watchedVideoIds.isNotEmpty;
                      }))
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          child: Center(child: Text("Start training to see progress!", style: TextStyle(color: Colors.grey))),
                        ),

                      const SizedBox(height: 30),
                      const Text(
                        'Weekly activity',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 15),
                      
                      // Weekly Chart
                      Container(
                        height: 250, 
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            _buildWeeklyBar(0, 'Mon', todayIndex, hasTrainedToday),
                            _buildWeeklyBar(1, 'Tue', todayIndex, hasTrainedToday),
                            _buildWeeklyBar(2, 'Wed', todayIndex, hasTrainedToday),
                            _buildWeeklyBar(3, 'Thu', todayIndex, hasTrainedToday),
                            _buildWeeklyBar(4, 'Fri', todayIndex, hasTrainedToday),
                            _buildWeeklyBar(5, 'Sat', todayIndex, hasTrainedToday),
                            _buildWeeklyBar(6, 'Sun', todayIndex, hasTrainedToday),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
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

  Widget _buildWeeklyBar(int index, String label, int todayIndex, bool hasTrainedToday) {
     bool isToday = index == todayIndex;
     // User logic: "day we are in is bold green highliteddd and updated once started training"
     // Interpretation: Always highlight day label. Bar fills if trained.
     
     double heightFactor = (isToday && hasTrainedToday) ? 0.8 : 0.05; 
     String percentage = (isToday && hasTrainedToday) ? '100%' : '0%';
     Color barColor = (isToday && hasTrainedToday) ? const Color(0xFF00A859) : Colors.grey[200]!;

     return Column(
       mainAxisAlignment: MainAxisAlignment.end,
       children: [
         Text(percentage, style: TextStyle(color: Colors.grey[600], fontSize: 10, fontWeight: FontWeight.bold)),
         const SizedBox(height: 6),
         Container(
           width: 12,
           height: 150 * heightFactor + 10, // Ensure strictly positive
           decoration: BoxDecoration(
             color: barColor,
             borderRadius: BorderRadius.circular(10),
             border: isToday && !hasTrainedToday ? Border.all(color: const Color(0xFF00A859), width: 1) : null, // Outline if today but no training?
           ),
         ),
         const SizedBox(height: 6),
         Text(
           label, 
           style: TextStyle(
             color: isToday ? const Color(0xFF00A859) : Colors.grey, 
             fontSize: 12,
             fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
           )
         ),
       ],
     );
  }

  Widget _buildHeaderStat(String label, String value, IconData icon, Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
         color: Colors.white,
         borderRadius: BorderRadius.circular(16),
         boxShadow: [
           BoxShadow(color: Colors.grey.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))
         ]
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
               color: const Color(0xFFE8F5E9), 
               shape: BoxShape.circle
            ),
            child: Icon(icon, color: iconColor == Colors.orange ? const Color(0xFF00A859) : iconColor, size: 20), 
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               mainAxisSize: MainAxisSize.min, // Added min constraint
               children: [
                 Text(
                   label, 
                   style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                   overflow: TextOverflow.ellipsis, // Safe wrapping
                   maxLines: 2,
                 ),
                 const SizedBox(height: 4),
                 Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
               ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildRecordCard(String title, String subtitle, String value, bool isGood) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 4),
              Text(subtitle, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            ],
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: isGood ? const Color(0xFF00A859) : Colors.orange,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillProgress(String label, double progress, String percentage) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text(percentage, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
             borderRadius: BorderRadius.circular(4),
             child: LinearProgressIndicator(
               value: progress,
               backgroundColor: Colors.grey[100],
               valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00A859)),
               minHeight: 8,
             ),
          )
        ],
      ),
    );
  }
}
