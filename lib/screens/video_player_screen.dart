import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/skill_model.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/view_models/skills_view_model.dart';
import 'package:flutter_application_1/view_models/auth_view_model.dart';
import 'package:url_launcher/url_launcher.dart';

class VideoPlayerScreen extends StatefulWidget {
  final SkillModel skill;
  final SkillLevel level;

  const VideoPlayerScreen({
    super.key,
    required this.skill,
    required this.level,
  });

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  
  Future<void> _launchVideo(String videoId) async {
    // In a real app we'd map ID to a thumbnail or title. 
    // For now using generic placeholder logic.
    // Construct YouTube URL (assuming ID is video ID or search term)
    // The dummy data has "ShootingBasics1", which isn't a valid ID.
    // So I'll do a search query.
    
    final url = 'https://www.youtube.com/results?search_query=${Uri.encodeComponent("${widget.skill.title} ${widget.level.title} $videoId")}';
    final Uri uri = Uri.parse(url);

    try {
      if (await canLaunchUrl(uri)) {
         await launchUrl(uri, mode: LaunchMode.externalApplication);
         
         // Mark as watched
         if (!mounted) return;
         final authViewModel = Provider.of<AuthViewModel>(context, listen: false);
         final skillsViewModel = Provider.of<SkillsViewModel>(context, listen: false);
         
         if (authViewModel.user != null) {
           await skillsViewModel.markVideoAsWatched(
             authViewModel.user!.uid,
             widget.skill.id,
             widget.level.levelNumber,
             videoId,
           );
         }
      } else {
        debugPrint('Could not launch $url');
      }
    } catch (e) {
      debugPrint('Error launching url: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.skill.title} - Level ${widget.level.levelNumber}'),
        backgroundColor: const Color(0xFF00A859),
      ),
      body: Consumer<SkillsViewModel>(
        builder: (context, viewModel, child) {
          final progress = viewModel.getProgress(widget.skill.id);
          final watchedVideos = progress.watchedVideoIds;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: widget.level.videoIds.length,
            itemBuilder: (context, index) {
              final videoId = widget.level.videoIds[index];
              final isWatched = watchedVideos.contains(videoId);

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isWatched ? Colors.green.withValues(alpha: 0.1) : Colors.red.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isWatched ? Icons.check : Icons.play_arrow,
                      color: isWatched ? Colors.green : Colors.red,
                    ),
                  ),
                  title: Text(
                    'Training Video ${index + 1}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      decoration: isWatched ? TextDecoration.lineThrough : null,
                      color: isWatched ? Colors.grey : Colors.black,
                    ),
                  ),
                  subtitle: Text(
                    isWatched ? 'Completed' : 'Tap to watch',
                    style: TextStyle(color: isWatched ? Colors.green : Colors.grey),
                  ),
                  trailing: const Icon(Icons.open_in_new, size: 16, color: Colors.grey),
                  onTap: () => _launchVideo(videoId),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
