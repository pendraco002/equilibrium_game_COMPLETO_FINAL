class Achievement {
  final String id;
  final String name;
  final String description;
  final String iconName;
  final AchievementType type;
  final AchievementRarity rarity;
  final int requiredValue;
  final int xpReward;
  final bool isSecret;
  final List<String> prerequisites;
  
  Achievement({
    required this.id,
    required this.name,
    required this.description,
    required this.iconName,
    required this.type,
    required this.rarity,
    required this.requiredValue,
    required this.xpReward,
    this.isSecret = false,
    this.prerequisites = const [],
  });

  factory Achievement.fromJson(Map<String, dynamic> json) {
    return Achievement(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      iconName: json['iconName'] as String,
      type: AchievementType.values.firstWhere(
        (e) => e.toString().split('.').last == json['type'],
        orElse: () => AchievementType.special,
      ),
      rarity: AchievementRarity.values.firstWhere(
        (e) => e.toString().split('.').last == json['rarity'],
        orElse: () => AchievementRarity.common,
      ),
      requiredValue: json['requiredValue'] as int,
      xpReward: json['xpReward'] as int,
      isSecret: json['isSecret'] as bool? ?? false,
      prerequisites: List<String>.from(json['prerequisites'] as List? ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'iconName': iconName,
      'type': type.toString().split('.').last,
      'rarity': rarity.toString().split('.').last,
      'requiredValue': requiredValue,
      'xpReward': xpReward,
      'isSecret': isSecret,
      'prerequisites': prerequisites,
    };
  }
}

class PlayerProgress {
  final String playerId;
  final int totalXp;
  final int currentLevel;
  final int gamesPlayed;
  final int gamesWon;
  final int totalScore;
  final int cardsPlayed;
  final int perfectGames;
  final int articlesRead;
  final Map<String, int> systemMastery; // systemId -> mastery level
  final List<String> unlockedAchievements;
  final Map<String, int> achievementProgress; // achievementId -> current progress
  final DateTime lastPlayed;
  final int streakDays;
  
  PlayerProgress({
    required this.playerId,
    this.totalXp = 0,
    this.currentLevel = 1,
    this.gamesPlayed = 0,
    this.gamesWon = 0,
    this.totalScore = 0,
    this.cardsPlayed = 0,
    this.perfectGames = 0,
    this.articlesRead = 0,
    this.systemMastery = const {},
    this.unlockedAchievements = const [],
    this.achievementProgress = const {},
    required this.lastPlayed,
    this.streakDays = 0,
  });

  factory PlayerProgress.fromJson(Map<String, dynamic> json) {
    return PlayerProgress(
      playerId: json['playerId'] as String,
      totalXp: json['totalXp'] as int? ?? 0,
      currentLevel: json['currentLevel'] as int? ?? 1,
      gamesPlayed: json['gamesPlayed'] as int? ?? 0,
      gamesWon: json['gamesWon'] as int? ?? 0,
      totalScore: json['totalScore'] as int? ?? 0,
      cardsPlayed: json['cardsPlayed'] as int? ?? 0,
      perfectGames: json['perfectGames'] as int? ?? 0,
      articlesRead: json['articlesRead'] as int? ?? 0,
      systemMastery: Map<String, int>.from(json['systemMastery'] as Map? ?? {}),
      unlockedAchievements: List<String>.from(json['unlockedAchievements'] as List? ?? []),
      achievementProgress: Map<String, int>.from(json['achievementProgress'] as Map? ?? {}),
      lastPlayed: DateTime.parse(json['lastPlayed'] as String),
      streakDays: json['streakDays'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'playerId': playerId,
      'totalXp': totalXp,
      'currentLevel': currentLevel,
      'gamesPlayed': gamesPlayed,
      'gamesWon': gamesWon,
      'totalScore': totalScore,
      'cardsPlayed': cardsPlayed,
      'perfectGames': perfectGames,
      'articlesRead': articlesRead,
      'systemMastery': systemMastery,
      'unlockedAchievements': unlockedAchievements,
      'achievementProgress': achievementProgress,
      'lastPlayed': lastPlayed.toIso8601String(),
      'streakDays': streakDays,
    };
  }

  int get xpForCurrentLevel => _getXpForLevel(currentLevel);
  int get xpForNextLevel => _getXpForLevel(currentLevel + 1);
  int get xpProgressInCurrentLevel => totalXp - xpForCurrentLevel;
  int get xpNeededForNextLevel => xpForNextLevel - totalXp;
  double get levelProgress => xpProgressInCurrentLevel / (xpForNextLevel - xpForCurrentLevel);

  static int _getXpForLevel(int level) {
    if (level <= 1) return 0;
    // Progressão exponencial: 100 * level^1.5
    return (100 * (level - 1) * (level - 1) * 1.5).round();
  }

  int getLevelForXp(int xp) {
    int level = 1;
    while (_getXpForLevel(level + 1) <= xp) {
      level++;
    }
    return level;
  }

  double getWinRate() {
    if (gamesPlayed == 0) return 0.0;
    return gamesWon / gamesPlayed;
  }

  double getAverageScore() {
    if (gamesPlayed == 0) return 0.0;
    return totalScore / gamesPlayed;
  }

  String getRankTitle() {
    if (currentLevel >= 50) return 'Mestre da Homeostase';
    if (currentLevel >= 40) return 'Especialista Médico';
    if (currentLevel >= 30) return 'Doutor em Fisiologia';
    if (currentLevel >= 25) return 'Pesquisador Sênior';
    if (currentLevel >= 20) return 'Cientista';
    if (currentLevel >= 15) return 'Estudante de Medicina';
    if (currentLevel >= 10) return 'Estagiário';
    if (currentLevel >= 5) return 'Aprendiz';
    return 'Iniciante';
  }

  PlayerProgress copyWith({
    String? playerId,
    int? totalXp,
    int? currentLevel,
    int? gamesPlayed,
    int? gamesWon,
    int? totalScore,
    int? cardsPlayed,
    int? perfectGames,
    int? articlesRead,
    Map<String, int>? systemMastery,
    List<String>? unlockedAchievements,
    Map<String, int>? achievementProgress,
    DateTime? lastPlayed,
    int? streakDays,
  }) {
    return PlayerProgress(
      playerId: playerId ?? this.playerId,
      totalXp: totalXp ?? this.totalXp,
      currentLevel: currentLevel ?? this.currentLevel,
      gamesPlayed: gamesPlayed ?? this.gamesPlayed,
      gamesWon: gamesWon ?? this.gamesWon,
      totalScore: totalScore ?? this.totalScore,
      cardsPlayed: cardsPlayed ?? this.cardsPlayed,
      perfectGames: perfectGames ?? this.perfectGames,
      articlesRead: articlesRead ?? this.articlesRead,
      systemMastery: systemMastery ?? this.systemMastery,
      unlockedAchievements: unlockedAchievements ?? this.unlockedAchievements,
      achievementProgress: achievementProgress ?? this.achievementProgress,
      lastPlayed: lastPlayed ?? this.lastPlayed,
      streakDays: streakDays ?? this.streakDays,
    );
  }
}

enum AchievementType {
  gamesPlayed,
  gamesWon,
  perfectGames,
  totalScore,
  cardsPlayed,
  articlesRead,
  systemMastery,
  streakDays,
  special,
}

enum AchievementRarity {
  common,
  uncommon,
  rare,
  epic,
  legendary,
}

class GameStats {
  final String gameId;
  final DateTime completedAt;
  final int score;
  final int turnsUsed;
  final int maxTurns;
  final bool isWin;
  final bool isPerfect;
  final String systemId;
  final String eventId;
  final List<String> cardsUsed;
  final int timeSpentSeconds;
  
  GameStats({
    required this.gameId,
    required this.completedAt,
    required this.score,
    required this.turnsUsed,
    required this.maxTurns,
    required this.isWin,
    required this.isPerfect,
    required this.systemId,
    required this.eventId,
    required this.cardsUsed,
    required this.timeSpentSeconds,
  });

  factory GameStats.fromJson(Map<String, dynamic> json) {
    return GameStats(
      gameId: json['gameId'] as String,
      completedAt: DateTime.parse(json['completedAt'] as String),
      score: json['score'] as int,
      turnsUsed: json['turnsUsed'] as int,
      maxTurns: json['maxTurns'] as int,
      isWin: json['isWin'] as bool,
      isPerfect: json['isPerfect'] as bool,
      systemId: json['systemId'] as String,
      eventId: json['eventId'] as String,
      cardsUsed: List<String>.from(json['cardsUsed'] as List),
      timeSpentSeconds: json['timeSpentSeconds'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gameId': gameId,
      'completedAt': completedAt.toIso8601String(),
      'score': score,
      'turnsUsed': turnsUsed,
      'maxTurns': maxTurns,
      'isWin': isWin,
      'isPerfect': isPerfect,
      'systemId': systemId,
      'eventId': eventId,
      'cardsUsed': cardsUsed,
      'timeSpentSeconds': timeSpentSeconds,
    };
  }

  double get efficiency => turnsUsed / maxTurns;
  int get xpEarned => _calculateXpEarned();

  int _calculateXpEarned() {
    int baseXp = 50;
    if (isWin) baseXp += 50;
    if (isPerfect) baseXp += 100;
    
    // Bônus por eficiência
    if (efficiency <= 0.5) baseXp += 50;
    else if (efficiency <= 0.7) baseXp += 25;
    
    // Bônus por pontuação
    baseXp += (score / 100).round();
    
    return baseXp;
  }
}

