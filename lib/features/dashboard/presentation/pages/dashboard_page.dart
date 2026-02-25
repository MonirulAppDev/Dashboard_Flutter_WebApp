import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/dashboard_bloc.dart';
import '../widgets/sidebar.dart';
import '../widgets/stat_card.dart';
import '../widgets/activity_chart.dart';
import '../widgets/topic_progress_card.dart';
import '../widgets/leaderboard_table.dart';
import '../widgets/knowledge_gain_chart.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        if (state is DashboardLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is DashboardError) {
          return Scaffold(body: Center(child: Text('Error: ${state.message}')));
        }

        if (state is DashboardLoaded) {
          return Scaffold(
            body: Row(
              children: [
                const SideBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 48,
                      vertical: 32,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Header(),
                        const SizedBox(height: 32),
                        _TopFilters(),
                        const SizedBox(height: 32),
                        _StatsSection(stats: state.stats),
                        const SizedBox(height: 32),
                        _TopicSection(state: state),
                        const SizedBox(height: 32),
                        _LeaderboardSection(state: state),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return const SizedBox();
      },
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Reports',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        TextButton.icon(
          onPressed: () {},
          icon: const Icon(
            Icons.download,
            size: 16,
            color: AppColors.textPrimary,
          ),
          label: const Text(
            'Download',
            style: TextStyle(color: AppColors.textPrimary, fontSize: 13),
          ),
        ),
      ],
    );
  }
}

class _TopFilters extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _FilterItem(label: 'Timeframe', value: 'All-time'),
        const SizedBox(width: 16),
        _FilterItem(label: 'People', value: 'All'),
        const SizedBox(width: 16),
        _FilterItem(label: 'Topic', value: 'All'),
      ],
    );
  }
}

class _FilterItem extends StatelessWidget {
  final String label;
  final String value;

  const _FilterItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          const Icon(Icons.arrow_drop_down, color: AppColors.textSecondary),
        ],
      ),
    );
  }
}

class _StatsSection extends StatelessWidget {
  final dynamic stats;

  const _StatsSection({required this.stats});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: StatCard(
                      title: 'Active Users',
                      value: '${stats.activeUsers}',
                      total: '${stats.totalActiveUsers}',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: StatCard(
                      title: 'Questions Answered',
                      value: '${stats.questionsAnswered}',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: StatCard(
                      title: 'Av. Session Length',
                      value: stats.avSessionLength,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: StatCard(
                      title: 'Starting Knowledge',
                      value: '${stats.startingKnowledge.toInt()}%',
                      chartSnippet: KnowledgeGainChart(
                        points: const [64, 65, 64, 66, 68, 67, 70],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: StatCard(
                      title: 'Current Knowledge',
                      value: '${stats.currentKnowledge.toInt()}%',
                      chartSnippet: KnowledgeGainChart(
                        points: const [80, 82, 81, 83, 85, 84, 86],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: StatCard(
                      title: 'Knowledge Gain',
                      value: '+${stats.knowledgeGain.toInt()}%',
                      chartSnippet: KnowledgeGainChart(
                        points: const [0, 5, 10, 15, 20, 25, 30, 34],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        // Hardcoded activity data for simplicity in demo
        const Expanded(
          flex: 2,
          child: ActivityChart(
            data: [
              {"month": "JAN", "value": 100},
              {"month": "FEB", "value": 140},
              {"month": "MAR", "value": 130},
              {"month": "APR", "value": 240},
              {"month": "MAY", "value": 130},
              {"month": "JUN", "value": 260},
              {"month": "JUL", "value": 180},
              {"month": "AUG", "value": 100},
              {"month": "SEP", "value": 240},
              {"month": "OCT", "value": 320},
              {"month": "NOV", "value": 350},
              {"month": "DEC", "value": 380},
            ],
          ),
        ),
      ],
    );
  }
}

class _TopicSection extends StatelessWidget {
  final DashboardLoaded state;

  const _TopicSection({required this.state});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TopicProgressCard(
            title: 'Weakest Topics',
            topics: state.weakestTopics,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: TopicProgressCard(
            title: 'Strongest Topics',
            topics: state.strongestTopics,
          ),
        ),
      ],
    );
  }
}

class _LeaderboardSection extends StatelessWidget {
  final DashboardLoaded state;

  const _LeaderboardSection({required this.state});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: LeaderboardCard(
            title: 'User Leaderboard',
            entries: state.userLeaderboard,
            metricLabel: 'Correct',
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: LeaderboardCard(
            title: 'Groups Leaderboard',
            entries: state.groupsLeaderboard,
            metricLabel: 'User',
          ),
        ),
      ],
    );
  }
}
