import 'package:base_2d3d_kit/data/repositories/notification_repository.dart';
import 'package:base_2d3d_kit/models/notification_model.dart';
import 'package:base_2d3d_kit/providers/database_provider.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotificationState {
  final List<NotificationModel> notifications;
  final int currentPage;
  final bool isLoadingMore;
  final bool hasMore;

  NotificationState({
    required this.notifications,
    required this.currentPage,
    this.isLoadingMore = false,
    this.hasMore = true,
  });

  NotificationState copyWith({
    List<NotificationModel>? notifications,
    int? currentPage,
    bool? isLoadingMore,
    bool? hasMore,
  }) {
    return NotificationState(
      notifications: notifications ?? this.notifications,
      currentPage: currentPage ?? this.currentPage,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}

class NotificationNotifier extends AsyncNotifier<NotificationState> {
  static const int _pageSize = 5;

  @override
  Future<NotificationState> build() async {
    return _fetchData(page: 0);
  }

  Future<NotificationState> _fetchData({required int page}) async {
    final repository = ref.read(notificationRepositoryProvider);
    final data = await repository.fetchNotifications(
      page: page,
      size: _pageSize,
    );

    return NotificationState(
      notifications: data,
      currentPage: page,
      hasMore: data.length == _pageSize,
    );
  }

  Future<void> refreshNotifications() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchData(page: 0));
  }

  Future<void> fetchNextPage() async {
    final currentState = state.value;
    if (currentState == null ||
        currentState.isLoadingMore ||
        !currentState.hasMore) {
      return;
    }

    state = AsyncValue.data(currentState.copyWith(isLoadingMore: true));

    final nextPage = currentState.currentPage + 1;
    final repository = ref.read(notificationRepositoryProvider);

    try {
      final newNotifications = await repository.fetchNotifications(
        page: nextPage,
        size: _pageSize,
      );

      state = AsyncValue.data(
        currentState.copyWith(
          notifications: [...currentState.notifications, ...newNotifications],
          currentPage: nextPage,
          isLoadingMore: false,
          hasMore: newNotifications.length == _pageSize,
        ),
      );
    } catch (e, _) {
      state = AsyncValue.data(currentState.copyWith(isLoadingMore: false));
    }
  }

  Future<void> markNotificationAsRead(int id) async {
    final currentState = state.value;
    if (currentState == null) return;

    try {
      final repository = ref.read(notificationRepositoryProvider);
      await repository.markAsRead(id);

      final updatedList = currentState.notifications.map((noti) {
        return noti.id == id ? noti.copyWith(read: true) : noti;
      }).toList();

      state = AsyncValue.data(
        currentState.copyWith(notifications: updatedList),
      );
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> markAllNotificationsAsRead() async {
    final currentState = state.value;
    if (currentState == null) return;

    try {
      final repository = ref.read(notificationRepositoryProvider);
      await repository.markAllAsRead();

      final updatedList = currentState.notifications.map((noti) {
        return noti.copyWith(read: true);
      }).toList();

      state = AsyncValue.data(
        currentState.copyWith(notifications: updatedList),
      );
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  final db = ref.watch(databaseProvider);
  final apiService = ref.watch(apiServiceProvider);
  return NotificationRepository(db, apiService);
});

final notificationProvider =
    AsyncNotifierProvider<NotificationNotifier, NotificationState>(() {
      return NotificationNotifier();
    });
