import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl/intl.dart'; // For date formatting? easier to manual format for URL logic validation
import 'package:flutter_application_1/screens/map_screen.dart';
import 'package:flutter_application_1/view_models/auth_view_model.dart';
import 'package:flutter_application_1/view_models/skills_view_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  Future<void> _launchCalendar() async {
    // Stick to "any coming day". Let's say tomorrow at 4 PM.
    final now = DateTime.now();
    final tomorrow = now.add(const Duration(days: 1));
    final sessionStart = DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 16, 0); // 4:00 PM
    final sessionEnd = sessionStart.add(const Duration(hours: 1));

    final DateFormat formatter = DateFormat('yyyyMMdd\'T\'HHmmss');
    final startStr = formatter.format(sessionStart);
    final endStr = formatter.format(sessionEnd);

    // Google Calendar Link
    // action=TEMPLATE
    // text=Team Practice Session
    // dates=YYYYMMDDTHHMMSS/YYYYMMDDTHHMMSS
    // location=Main Field
    final url = 'https://calendar.google.com/calendar/render?action=TEMPLATE&text=Team+Practice+Session&dates=$startStr/$endStr&location=Main+Field';
    
    await _launchURL(url);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<AuthViewModel, SkillsViewModel>(
      builder: (context, authViewModel, skillsViewModel, child) {
        final user = authViewModel.userModel;
        final String displayName = user?.fullName.split(' ')[0] ?? 'Player';
        final activeSkills = skillsViewModel.activeSkills;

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
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Welcome back,',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                displayName,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          CircleAvatar(
                            radius: 25,
                            backgroundColor: Colors.white,
                            child: Text(
                              displayName.isNotEmpty ? displayName[0].toUpperCase() : 'P',
                              style: const TextStyle(
                                color: Color(0xFF00A859), 
                                fontWeight: FontWeight.bold,
                                fontSize: 20
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Let\'s get better every day!',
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
                            child: _buildStatCard(
                              'Current Streak',
                              '0 days', // Hardcoded as per request
                              Icons.local_fire_department,
                              Colors.orange,
                              0.0,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildStatCard(
                              'Total Minutes',
                              '${user?.totalMinutes ?? 0} min',
                              Icons.timer,
                              Colors.green,
                              ((user?.totalMinutes ?? 0) / 1000).clamp(0.0, 1.0), // Example progress
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),

                      // Today's Plan
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Today\'s Plan',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          // Optional: Total time derived from active skills?
                          // For now, hide it if empty or show "Dynamic"
                          if (activeSkills.isNotEmpty)
                             Text(
                              '${activeSkills.length * 15} min', // approx
                              style: const TextStyle(
                                color: Color(0xFF00A859),
                                fontSize: 14,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 15),

                      if (activeSkills.isEmpty)
                        Container(
                          padding: const EdgeInsets.all(20),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey[200]!)
                          ),
                          child: Column(
                            children: [
                               const Icon(Icons.fitness_center, size: 40, color: Colors.grey),
                               const SizedBox(height: 10),
                               const Text("No active training yet.", style: TextStyle(color: Colors.grey)),
                               const SizedBox(height: 5),
                               const Text("Go to Skills to start!", style: TextStyle(color: Color(0xFF00A859), fontWeight: FontWeight.bold)),
                            ],
                          )
                        )
                      else
                        ...activeSkills.map((skill) => _buildPlanItem(
                          skill.title,
                          'Level ${skillsViewModel.getProgress(skill.id).currentLevel}',
                          skill.icon,
                          skill.iconColor.withValues(alpha: 0.1),
                          skill.iconColor,
                        )),

                      const SizedBox(height: 20),
                      
                      // "Start Training" button could link to Skills tab if empty, or first active skill
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                             // Switch to Skills Tab via main navigation?
                             // Or just push SkillsScreen
                             // Since we are inside a TabView in Main, we can't easily switch tab programmatically without controller.
                             // But we can just direct them to what to do.
                             // Let's launch a generic video search if no specific plan
                             if (activeSkills.isNotEmpty) {
                               // Launch the first one's video?
                               // Or just go to youtube
                               _launchURL('https://www.youtube.com/results?search_query=${activeSkills.first.title}+training');
                             } else {
                               // Open Skills Screen? 
                               // It's a tab. We can show a snackbar "Go to Skills tab"
                               ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Go to the Skills tab to pick a training plan!')));
                             }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF00A859),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.play_arrow_outlined,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                activeSkills.isNotEmpty ? 'Continue Training' : 'Start Training',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),
                      const Text(
                        'Upcoming Session',
                        style: TextStyle(
                          color: Color(0xFF00A859),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Upcoming Session Card (Clickable)
                      GestureDetector(
                        onTap: _launchCalendar,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.grey[200]!),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                               BoxShadow(
                                color: Colors.grey.withValues(alpha: 0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF00A859),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      DateFormat('MMM').format(DateTime.now().add(const Duration(days: 1))).toUpperCase(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                      ),
                                    ),
                                    Text(
                                      DateFormat('d').format(DateTime.now().add(const Duration(days: 1))),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Team Practice Session',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.access_time,
                                          size: 14,
                                          color: Colors.grey,
                                        ),
                                        const SizedBox(width: 4),
                                        const Text(
                                          '4:00 PM',
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        const Icon(
                                          Icons.location_on,
                                          size: 14,
                                          color: Colors.grey,
                                        ),
                                        const SizedBox(width: 4),
                                        const Text(
                                          'Main Field',
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.calendar_today, color: Color(0xFF00A859)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MapScreen()),
              );
            },
            backgroundColor: const Color(0xFF00A859),
            child: const Icon(Icons.map, color: Colors.white),
          ),
        );
      },
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
    double progress,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 15),
          Text(title, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 10),
          // Circular progress
          SizedBox(
            height: 30,
            width: 30,
            child: CircularProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[100],
              valueColor: AlwaysStoppedAnimation<Color>(color),
              strokeWidth: 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanItem(
    String title,
    String subtitle,
    IconData icon,
    Color bgColor,
    Color iconColor,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
            BoxShadow(
            color: Colors.grey.withValues(alpha: 0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
            ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 16),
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
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20,
            width: 20,
            child: const Icon(Icons.chevron_right, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
