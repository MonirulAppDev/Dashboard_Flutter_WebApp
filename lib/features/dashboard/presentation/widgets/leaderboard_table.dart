import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/dashboard_entities.dart';

class LeaderboardCard extends StatelessWidget {
  final String title;
  final List<LeaderboardEntry> entries;
  final String metricLabel;

  const LeaderboardCard({
    super.key,
    required this.title,
    required this.entries,
    required this.metricLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 20),
            ...entries.map(
              (entry) =>
                  _LeaderboardEntryItem(entry: entry, metricLabel: metricLabel),
            ),
          ],
        ),
      ),
    );
  }
}

class _LeaderboardEntryItem extends StatelessWidget {
  final LeaderboardEntry entry;
  final String metricLabel;

  const _LeaderboardEntryItem({required this.entry, required this.metricLabel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.divider,
            child: const Icon(
              Icons.person,
              size: 16,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  '${entry.points} Points - ${entry.correctness.toInt()}% $metricLabel',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${entry.rank}',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            entry.trend > 0 ? Icons.arrow_drop_up : Icons.arrow_drop_down,
            color: entry.trend > 0 ? AppColors.accentGreen : Colors.red,
            size: 20,
          ),
        ],
      ),
    );
  }
}
