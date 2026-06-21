import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/skills_data.dart';
import 'package:flutter_application_1/models/skill_model.dart';
import 'package:flutter_application_1/models/user_model.dart';
import 'package:flutter_application_1/models/user_progress_model.dart';
import 'package:flutter_application_1/services/firestore_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SkillsViewModel extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  
  List<SkillModel> get allSkills => appSkills;
  
  // Map<SkillID, UserSkillProgress>
  Map<String, UserSkillProgress> _userProgress = {};
  
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  bool get hasLoaded => _userProgress.isNotEmpty;
  
  String? _currentUserId;
  String? get currentUserId => _currentUserId;

  String _selectedFilter = 'All';
  String get selectedFilter => _selectedFilter;

  final List<String> _filters = [
    'All',
    'Attacker',
    'Midfielder',
    'Defender',
    'Goalkeeper',
  ];
  List<String> get filters => _filters;

  void addBundle(String bundleName) {
    if (!_filters.contains(bundleName)) {
      _filters.add(bundleName);
      notifyListeners();
    }
  }

  void setFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  // Load progress from User Model
  Future<void> loadUserProgress(UserModel user) async {
    // If we already loaded this user's data, don't reload to avoid overwriting with stale auth data
    if (_currentUserId == user.uid && _userProgress.isNotEmpty) return;
    
    _isLoading = true;
    _currentUserId = user.uid; // Track user
    notifyListeners();

    // Convert Map from Firestore to Map<String, UserSkillProgress>
    _userProgress = {};
    if (user.skillProgress.isNotEmpty) {
      user.skillProgress.forEach((key, value) {
        _userProgress[key] = UserSkillProgress.fromMap(Map<String, dynamic>.from(value));
      });
    } else {
      // First time load? Initialize based on level if needed
      await _initializeProgressForLevel(user);
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> _initializeProgressForLevel(UserModel user) async {
    // If user has no progress stats, we initialize based on their starting level
    if (user.skillProgress.isNotEmpty) return;

    int levelsToComplete = 0;
    if (user.skillLevel == 'Intermediate') levelsToComplete = 1; // Maps to User's "Level 4" concept
    if (user.skillLevel == 'Advanced') levelsToComplete = 2; // Maps to User's "Level 6-7" concept

    if (levelsToComplete > 0) {
      for (var skill in appSkills) {
        List<String> videosToMarkWatched = [];
        
        // Mark videos of previous levels as watched
        for (int i = 1; i <= levelsToComplete; i++) {
           // Find level safely
           try {
             var level = skill.levels.firstWhere((l) => l.levelNumber == i);
             videosToMarkWatched.addAll(level.videoIds);
           } catch (e) {
             // Level might not exist if data is sparse, skip
           }
        }

        final progress = UserSkillProgress(
          skillId: skill.id,
          currentLevel: levelsToComplete + 1, // Start at next level
          watchedVideoIds: videosToMarkWatched,
          currentLevelProgress: 0.0, // New level starts at 0
          isCompleted: false,
        );
        
        _userProgress[skill.id] = progress;
        // Await save to ensure consistency
        await _saveProgress(user.uid, progress);
      }
    }
  }

  UserSkillProgress getProgress(String skillId) {
    return _userProgress[skillId] ?? UserSkillProgress(skillId: skillId);
  }

  bool isLevelLocked(String skillId, int levelNumber) {
    // Level 1 is always unlocked
    if (levelNumber == 1) return false;

    final progress = getProgress(skillId);
    
    // If current user level is higher than this level, it's unlocked (completed)
    if (progress.currentLevel > levelNumber) return false;

    // If current user level matches this level, it's unlocked (in progress)
    if (progress.currentLevel == levelNumber) return false;

    // Otherwise locked
    return true;
  }

  Future<void> markVideoAsWatched(String userId, String skillId, int levelNumber, String videoId) async {
    final progress = getProgress(skillId);
    
    if (!progress.watchedVideoIds.contains(videoId)) {
      List<String> newWatched = List.from(progress.watchedVideoIds)..add(videoId);
      
      // Calculate new progress percentage for THIS level
      final skill = appSkills.firstWhere((s) => s.id == skillId);
      final level = skill.levels.firstWhere((l) => l.levelNumber == levelNumber);
      
      // Count how many videos of THIS level are watched
      int currentLevelWatchedCount = newWatched.where((id) => level.videoIds.contains(id)).length;
      double newPercentage = currentLevelWatchedCount / level.videoIds.length;
      
      bool levelUp = false;
      int newLevel = progress.currentLevel;
      
      // Check for Level Up (80% threshold)
      if (newPercentage >= (level.requiredCompletionForUnlock / 100)) {
        // If we haven't already moved past this level
        if (progress.currentLevel == levelNumber) {
           // Check if there is a next level
           if (skill.levels.any((l) => l.levelNumber == levelNumber + 1)) {
             newLevel = levelNumber + 1;
             levelUp = true;
             newPercentage = 0.0; // Reset for next level
           }
        }
      }

      final newProgress = progress.copyWith(
        watchedVideoIds: newWatched,
        currentLevelProgress: levelUp ? 0.0 : newPercentage,
        currentLevel: newLevel,
      );

      _userProgress[skillId] = newProgress;
      notifyListeners();
      
      await _saveProgress(userId, newProgress);

      // --- NEW STATS LOGIC ---
      Map<String, dynamic> statsUpdates = {
        'totalMinutes': FieldValue.increment(5),
        'lastTrainingDate': DateTime.now().toIso8601String().split('T')[0], // YYYY-MM-DD
      };

      if (levelUp) {
        statsUpdates['sessionsCount'] = FieldValue.increment(1);
        statsUpdates['userLevel'] = FieldValue.increment(1);
        
        // Achievement: Skill Name Level X
        final skillName = skill.title;
        statsUpdates['achievements'] = FieldValue.arrayUnion(['$skillName Level $newLevel']);
      }

      // Check for Skill Completion (Milestone)
      // If we are at the last level and finished it (or close enough)
      // Actually, if levelUp failed but we met threshold, we might be done.
      // But let's assume if we maxed out the last level.
      bool isLastLevel = !skill.levels.any((l) => l.levelNumber > levelNumber);
      if (isLastLevel && newPercentage >= (level.requiredCompletionForUnlock / 100)) {
         statsUpdates['milestones'] = FieldValue.arrayUnion([skill.title]);
      }

      await _firestoreService.updateUserFields(userId, statsUpdates);

      // Check Achievements (Legacy logic, maybe keep?)
      // We are superseding it with the new logic requested implicitly, but "first_step" etc still valid.
      await _checkAchievements(userId, skillId, newProgress, newLevel > progress.currentLevel);
    }
  }

  Future<void> _checkAchievements(String userId, String skillId, UserSkillProgress progress, bool leveledUp) async {
      // Keep existing logic for specific named achievements if desired, 
      // but strictly "unique name after each level" is handled above.
      // We won't remove this to avoid removing features, but we won't duplicate.
  }

  Future<void> _saveProgress(String userId, UserSkillProgress progress) async {
    await _firestoreService.updateUserProgress(userId, progress);
  }
  
  List<SkillModel> get displayedSkills {
    if (_selectedFilter == 'All') {
      return appSkills;
    } else {
      return appSkills.where((skill) => skill.category == _selectedFilter).toList();
    }
  }

  List<SkillModel> get activeSkills {
    // Return skills where user has made ANY progress (watched videos or completed levels)
    // Capped at 3
    final started = appSkills.where((skill) {
      final prog = getProgress(skill.id);
      return prog.currentLevel > 1 || prog.watchedVideoIds.isNotEmpty;
    }).toList();
    return started.take(3).toList();
  }
}
