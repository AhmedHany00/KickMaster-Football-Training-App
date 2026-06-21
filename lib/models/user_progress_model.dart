class UserSkillProgress {
  final String skillId;
  final int currentLevel;
  final List<String> watchedVideoIds;
  final double currentLevelProgress; // 0.0 to 1.0
  final bool isCompleted;

  UserSkillProgress({
    required this.skillId,
    this.currentLevel = 1,
    this.watchedVideoIds = const [],
    this.currentLevelProgress = 0.0,
    this.isCompleted = false,
  });

  factory UserSkillProgress.fromMap(Map<String, dynamic> data) {
    return UserSkillProgress(
      skillId: data['skillId'] ?? '',
      currentLevel: data['currentLevel'] ?? 1,
      watchedVideoIds: List<String>.from(data['watchedVideoIds'] ?? []),
      currentLevelProgress: (data['currentLevelProgress'] ?? 0.0).toDouble(),
      isCompleted: data['isCompleted'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'skillId': skillId,
      'currentLevel': currentLevel,
      'watchedVideoIds': watchedVideoIds,
      'currentLevelProgress': currentLevelProgress,
      'isCompleted': isCompleted,
    };
  }

  UserSkillProgress copyWith({
    String? skillId,
    int? currentLevel,
    List<String>? watchedVideoIds,
    double? currentLevelProgress,
    bool? isCompleted,
  }) {
    return UserSkillProgress(
      skillId: skillId ?? this.skillId,
      currentLevel: currentLevel ?? this.currentLevel,
      watchedVideoIds: watchedVideoIds ?? this.watchedVideoIds,
      currentLevelProgress: currentLevelProgress ?? this.currentLevelProgress,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
