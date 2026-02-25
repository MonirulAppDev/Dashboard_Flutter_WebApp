import '../../domain/entities/dashboard_entities.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/dashboard_local_data_source.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardLocalDataSource localDataSource;

  DashboardRepositoryImpl({required this.localDataSource});

  @override
  Future<DashboardStats> getStats() => localDataSource.getStats();

  @override
  Future<List<TopicProgress>> getWeakestTopics() =>
      localDataSource.getWeakestTopics();

  @override
  Future<List<TopicProgress>> getStrongestTopics() =>
      localDataSource.getStrongestTopics();

  @override
  Future<List<LeaderboardEntry>> getUserLeaderboard() =>
      localDataSource.getUserLeaderboard();

  @override
  Future<List<LeaderboardEntry>> getGroupsLeaderboard() =>
      localDataSource.getGroupsLeaderboard();
}
