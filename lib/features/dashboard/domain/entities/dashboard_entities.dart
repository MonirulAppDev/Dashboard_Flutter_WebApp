import 'package:equatable/equatable.dart';

class DashboardStats extends Equatable {
  final int activeUsers;
  final int totalActiveUsers;
  final int questionsAnswered;
  final String avSessionLength;
  final double startingKnowledge;
  final double currentKnowledge;
  final double knowledgeGain;
  final List<double> knowledgeGainPoints;

  const DashboardStats({
    required this.activeUsers,
    required this.totalActiveUsers,
    required this.questionsAnswered,
    required this.avSessionLength,
    required this.startingKnowledge,
    required this.currentKnowledge,
    required this.knowledgeGain,
    required this.knowledgeGainPoints,
  });

  @override
  List<Object?> get props => [
    activeUsers,
    totalActiveUsers,
    questionsAnswered,
    avSessionLength,
    startingKnowledge,
    currentKnowledge,
    knowledgeGain,
    knowledgeGainPoints,
  ];
}

class TopicProgress extends Equatable {
  final String name;
  final double percentage;
  final String imagePath;
  final bool isWeakest;

  const TopicProgress({
    required this.name,
    required this.percentage,
    required this.imagePath,
    this.isWeakest = true,
  });

  @override
  List<Object?> get props => [name, percentage, imagePath, isWeakest];
}

class LeaderboardEntry extends Equatable {
  final String name;
  final int points;
  final double correctness;
  final String imagePath;
  final int rank;
  final int trend; // 1: up, -1: down, 0: neutral

  const LeaderboardEntry({
    required this.name,
    required this.points,
    required this.correctness,
    required this.imagePath,
    required this.rank,
    required this.trend,
  });

  @override
  List<Object?> get props => [
    name,
    points,
    correctness,
    imagePath,
    rank,
    trend,
  ];
}
