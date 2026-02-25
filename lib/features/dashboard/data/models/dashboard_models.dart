import '../../domain/entities/dashboard_entities.dart';

class DashboardStatsModel extends DashboardStats {
  const DashboardStatsModel({
    required super.activeUsers,
    required super.totalActiveUsers,
    required super.questionsAnswered,
    required super.avSessionLength,
    required super.startingKnowledge,
    required super.currentKnowledge,
    required super.knowledgeGain,
    required super.knowledgeGainPoints,
  });

  factory DashboardStatsModel.fromJson(Map<String, dynamic> json) {
    return DashboardStatsModel(
      activeUsers: json['activeUsers'],
      totalActiveUsers: json['totalActiveUsers'],
      questionsAnswered: json['questionsAnswered'],
      avSessionLength: json['avSessionLength'],
      startingKnowledge: json['startingKnowledge'].toDouble(),
      currentKnowledge: json['currentKnowledge'].toDouble(),
      knowledgeGain: json['knowledgeGain'].toDouble(),
      knowledgeGainPoints: List<double>.from(
        json['knowledgeGainPoints'].map((x) => x.toDouble()),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'activeUsers': activeUsers,
      'totalActiveUsers': totalActiveUsers,
      'questionsAnswered': questionsAnswered,
      'avSessionLength': avSessionLength,
      'startingKnowledge': startingKnowledge,
      'currentKnowledge': currentKnowledge,
      'knowledgeGain': knowledgeGain,
      'knowledgeGainPoints': knowledgeGainPoints,
    };
  }
}

class TopicProgressModel extends TopicProgress {
  const TopicProgressModel({
    required super.name,
    required super.percentage,
    required super.imagePath,
    super.isWeakest = true,
  });

  factory TopicProgressModel.fromJson(Map<String, dynamic> json) {
    return TopicProgressModel(
      name: json['name'],
      percentage: json['percentage'].toDouble(),
      imagePath: json['imagePath'],
      isWeakest: json['isWeakest'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'percentage': percentage,
      'imagePath': imagePath,
      'isWeakest': isWeakest,
    };
  }
}

class LeaderboardEntryModel extends LeaderboardEntry {
  const LeaderboardEntryModel({
    required super.name,
    required super.points,
    required super.correctness,
    required super.imagePath,
    required super.rank,
    required super.trend,
  });

  factory LeaderboardEntryModel.fromJson(Map<String, dynamic> json) {
    return LeaderboardEntryModel(
      name: json['name'],
      points: json['points'],
      correctness: json['correctness'].toDouble(),
      imagePath: json['imagePath'],
      rank: json['rank'],
      trend: json['trend'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'points': points,
      'correctness': correctness,
      'imagePath': imagePath,
      'rank': rank,
      'trend': trend,
    };
  }
}
