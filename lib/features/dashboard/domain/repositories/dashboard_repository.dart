import '../../domain/entities/dashboard_entities.dart';

abstract class DashboardRepository {
  Future<DashboardStats> getStats();
  Future<List<TopicProgress>> getWeakestTopics();
  Future<List<TopicProgress>> getStrongestTopics();
  Future<List<LeaderboardEntry>> getUserLeaderboard();
  Future<List<LeaderboardEntry>> getGroupsLeaderboard();
}
