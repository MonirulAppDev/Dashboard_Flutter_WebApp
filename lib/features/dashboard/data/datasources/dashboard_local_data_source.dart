import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/dashboard_models.dart';
import '../../../../core/database/database_helper.dart';

abstract class DashboardLocalDataSource {
  Future<DashboardStatsModel> getStats();
  Future<List<TopicProgressModel>> getWeakestTopics();
  Future<List<TopicProgressModel>> getStrongestTopics();
  Future<List<LeaderboardEntryModel>> getUserLeaderboard();
  Future<List<LeaderboardEntryModel>> getGroupsLeaderboard();
}

class DashboardLocalDataSourceImpl implements DashboardLocalDataSource {
  final DatabaseHelper databaseHelper;

  DashboardLocalDataSourceImpl({required this.databaseHelper});

  Future<Map<String, dynamic>> _loadJsonData() async {
    final String response = await rootBundle.loadString(
      'assets/data/dashboard_data.json',
    );
    return json.decode(response);
  }

  @override
  Future<DashboardStatsModel> getStats() async {
    final data = await _loadJsonData();
    return DashboardStatsModel.fromJson(data['stats']);
  }

  @override
  Future<List<TopicProgressModel>> getWeakestTopics() async {
    final data = await _loadJsonData();
    return List<TopicProgressModel>.from(
      data['weakestTopics'].map((x) => TopicProgressModel.fromJson(x)),
    );
  }

  @override
  Future<List<TopicProgressModel>> getStrongestTopics() async {
    final data = await _loadJsonData();
    return List<TopicProgressModel>.from(
      data['strongestTopics'].map((x) => TopicProgressModel.fromJson(x)),
    );
  }

  @override
  Future<List<LeaderboardEntryModel>> getUserLeaderboard() async {
    final data = await _loadJsonData();
    return List<LeaderboardEntryModel>.from(
      data['userLeaderboard'].map((x) => LeaderboardEntryModel.fromJson(x)),
    );
  }

  @override
  Future<List<LeaderboardEntryModel>> getGroupsLeaderboard() async {
    final data = await _loadJsonData();
    return List<LeaderboardEntryModel>.from(
      data['groupsLeaderboard'].map((x) => LeaderboardEntryModel.fromJson(x)),
    );
  }
}
