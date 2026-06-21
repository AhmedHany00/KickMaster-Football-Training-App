class UserModel {
  final String uid;
  final String email;
  final String fullName;
  final String position; // Attacker, Midfielder, Defender, Goalkeeper
  final String playerNumber;
  final String skillLevel; // Beginner, Intermediate, Advanced
  final String phoneNumber;
  final Map<String, dynamic> skillProgress; // Map<SkillID, ProgressData>
  final List<String> achievements; 
  final List<String> milestones;

  // Stats
  final int totalMinutes;
  final int sessionsCount; // Updates after each level?
  final int userLevel; // Updates after each level?
  
  // Activity Tracking
  final String? lastTrainingDate; // ISOString YYYY-MM-DD

  UserModel({
    required this.uid,
    required this.email,
    required this.fullName,
    required this.position,
    required this.playerNumber,
    required this.skillLevel,
    this.phoneNumber = '',
    this.skillProgress = const {},
    this.achievements = const [],
    this.milestones = const [],
    this.totalMinutes = 0,
    this.sessionsCount = 0,
    this.userLevel = 1,
    this.lastTrainingDate,
  });

  factory UserModel.fromMap(Map<String, dynamic> data, String documentId) {
    return UserModel(
      uid: documentId,
      email: data['email'] ?? '',
      fullName: data['fullName'] ?? '',
      position: data['position'] ?? 'Player',
      playerNumber: data['playerNumber'] ?? '',
      skillLevel: data['skillLevel'] ?? 'Beginner',
      phoneNumber: data['phoneNumber'] ?? '',
      skillProgress: data['skillProgress'] ?? {},
      achievements: List<String>.from(data['achievements'] ?? []),
      milestones: List<String>.from(data['milestones'] ?? []),
      totalMinutes: data['totalMinutes'] ?? 0,
      sessionsCount: data['sessionsCount'] ?? 0,
      userLevel: data['userLevel'] ?? 1,
      lastTrainingDate: data['lastTrainingDate'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'fullName': fullName,
      'position': position,
      'playerNumber': playerNumber,
      'skillLevel': skillLevel,
      'phoneNumber': phoneNumber,
      'skillProgress': skillProgress,
      'achievements': achievements,
      'milestones': milestones,
      'totalMinutes': totalMinutes,
      'sessionsCount': sessionsCount,
      'userLevel': userLevel,
      'lastTrainingDate': lastTrainingDate,
    };
  }
}
