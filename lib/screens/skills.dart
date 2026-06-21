import 'package:flutter/material.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/models/skill_model.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/view_models/skills_view_model.dart';
import 'package:flutter_application_1/view_models/auth_view_model.dart';
import 'package:flutter_application_1/models/user_progress_model.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_application_1/screens/video_player_screen.dart';

class SkillsScreen extends StatefulWidget {
  const SkillsScreen({super.key});

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authViewModel = Provider.of<AuthViewModel>(context, listen: false);
      final skillsViewModel = Provider.of<SkillsViewModel>(context, listen: false);
      
      if (authViewModel.userModel != null) {
        skillsViewModel.loadUserProgress(authViewModel.userModel!);
      }
    });
  }

  Future<void> _launchVideo(String videoId) async {
    // In a real app, map ID to URL. Here we search YouTube.
    final Uri uri = Uri.parse('https://www.youtube.com/results?search_query=football+skill+$videoId');
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
       debugPrint('Could not launch video');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SkillsViewModel>(
      builder: (context, skillsViewModel, child) {
        final displayedSkills = skillsViewModel.displayedSkills;
        final selectedFilter = skillsViewModel.selectedFilter;
        final filters = skillsViewModel.filters;
        final authViewModel = Provider.of<AuthViewModel>(context);

        if (skillsViewModel.isLoading) {
          return const Center(child: CircularProgressIndicator(color: Color(0xFF00A859)));
        }

        return Scaffold(
          backgroundColor: const Color(0xFFF9FAFB),
          body: Column(
            children: [
              // Custom Header
              Container(
                padding: const EdgeInsets.only(top: 50, left: 20, right: 20, bottom: 20),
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
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.white),
                            onPressed: () {
                              Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(builder: (context) => const MyHomePage()),
                                (Route<dynamic> route) => false,
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 15),
                        const Text(
                          'My Skills',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      'Master your game, one level at a time.',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Filters
                      Container(
                        height: 60,
                        margin: const EdgeInsets.symmetric(vertical: 20),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: filters.length,
                          itemBuilder: (context, index) {
                            final filter = filters[index];
                            final isSelected = selectedFilter == filter;
                            return Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: ChoiceChip(
                                label: Text(
                                  filter,
                                  style: TextStyle(
                                    color: isSelected ? Colors.white : Colors.black87,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  ),
                                ),
                                selected: isSelected,
                                onSelected: (selected) {
                                  skillsViewModel.setFilter(filter);
                                },
                                backgroundColor: Colors.white,
                                selectedColor: const Color(0xFF00A859),
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                side: BorderSide.none,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                            );
                          },
                        ),
                      ),

                      // Skills List
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          children: displayedSkills.map((skill) {
                            final progress = skillsViewModel.getProgress(skill.id);
                            final currentLevelNum = progress.currentLevel;
                            
                            // Get details for CURRENT level
                            final currentLevel = skill.levels.firstWhere(
                              (l) => l.levelNumber == currentLevelNum,
                              orElse: () => skill.levels.last, // Helper fallback
                            );
                            
                            return _buildSkillCard(
                              context: context,
                              skill: skill,
                              currentLevel: currentLevel,
                              progress: progress, // Pass full progress object
                              userId: authViewModel.user!.uid,
                              viewModel: skillsViewModel,
                            );
                          }).toList(),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSkillCard({
    required BuildContext context,
    required SkillModel skill,
    required SkillLevel currentLevel,
    required UserSkillProgress progress,
    required String userId,
    required SkillsViewModel viewModel,
  }) {
    final progressPct = progress.currentLevelProgress;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: skill.iconColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(skill.icon, color: skill.iconColor, size: 28),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      skill.title,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Level ${currentLevel.levelNumber}: ${currentLevel.title}',
                      style: const TextStyle(fontSize: 14, color: Color(0xFF00A859), fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      currentLevel.description,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Progress', style: TextStyle(color: Colors.grey)),
              Text(
                '${(progressPct * 100).toInt()}%',
                style: const TextStyle(color: Color(0xFF00A859), fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: LinearProgressIndicator(
              value: progressPct,
              color: const Color(0xFF00A859),
              backgroundColor: Colors.grey[200],
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 20),
          
          Row(
            children: [
               Expanded(
                 flex: 2,
                 child: SizedBox(
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {
                      // Find next unwatched video
                      String? nextVideoId;
                      for (var vid in currentLevel.videoIds) {
                        if (!progress.watchedVideoIds.contains(vid)) {
                          nextVideoId = vid;
                          break;
                        }
                      }
                      
                      // If all watched for this level but not leveled up yet, just show first or last
                      nextVideoId ??= currentLevel.videoIds.first;
                      
                      // Launch Logic
                      _launchVideo(nextVideoId);
                      
                      // Mark as watched immediately as requested
                      viewModel.markVideoAsWatched(userId, skill.id, currentLevel.levelNumber, nextVideoId);
                      
                      ScaffoldMessenger.of(context).showSnackBar(
                         const SnackBar(content: Text('Starting training... (Marked as started)')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00A859),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.play_circle_fill, color: Colors.white, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          progressPct > 0 ? 'Continue' : 'Start',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                           ),
               ),
               const SizedBox(width: 10),
               Expanded(
                 flex: 1,
                 child: SizedBox(
                   height: 45,
                   child: OutlinedButton(
                     onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => VideoPlayerScreen(skill: skill, level: currentLevel)),
                        );
                     },
                     style: OutlinedButton.styleFrom(
                       foregroundColor: Colors.grey[700],
                       side: BorderSide(color: Colors.grey[300]!),
                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                     ),
                     child: const Text('List'),
                   ),
                 ),
               ),
            ],
          ),
        ],
      ),
    );
  }
}
