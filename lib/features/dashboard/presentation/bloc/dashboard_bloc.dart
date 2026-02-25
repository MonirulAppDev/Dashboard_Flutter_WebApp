import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/dashboard_entities.dart';
import '../../domain/repositories/dashboard_repository.dart';

// Events
abstract class DashboardEvent extends Equatable {
  const DashboardEvent();
  @override
  List<Object> get props => [];
}

class LoadDashboardData extends DashboardEvent {}

// States
abstract class DashboardState extends Equatable {
  const DashboardState();
  @override
  List<Object> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final DashboardStats stats;
  final List<TopicProgress> weakestTopics;
  final List<TopicProgress> strongestTopics;
  final List<LeaderboardEntry> userLeaderboard;
  final List<LeaderboardEntry> groupsLeaderboard;

  const DashboardLoaded({
    required this.stats,
    required this.weakestTopics,
    required this.strongestTopics,
    required this.userLeaderboard,
    required this.groupsLeaderboard,
  });

  @override
  List<Object> get props => [
    stats,
    weakestTopics,
    strongestTopics,
    userLeaderboard,
    groupsLeaderboard,
  ];
}

class DashboardError extends DashboardState {
  final String message;
  const DashboardError(this.message);
  @override
  List<Object> get props => [message];
}

// BLoC
class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final DashboardRepository repository;

  DashboardBloc({required this.repository}) : super(DashboardInitial()) {
    on<LoadDashboardData>((event, emit) async {
      emit(DashboardLoading());
      try {
        final stats = await repository.getStats();
        final weakest = await repository.getWeakestTopics();
        final strongest = await repository.getStrongestTopics();
        final users = await repository.getUserLeaderboard();
        final groups = await repository.getGroupsLeaderboard();

        emit(
          DashboardLoaded(
            stats: stats,
            weakestTopics: weakest,
            strongestTopics: strongest,
            userLeaderboard: users,
            groupsLeaderboard: groups,
          ),
        );
      } catch (e) {
        emit(DashboardError(e.toString()));
      }
    });
  }
}
