import 'dart:async';
import 'package:base_2d3d_kit/data/repositories/twod_order_repository.dart';
import 'package:base_2d3d_kit/models/twod_order_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:base_2d3d_kit/providers/database_provider.dart';
import 'package:base_2d3d_kit/services/api_service.dart';

class TwodOrderState {
  final List<TwodOrderModel> orders;
  final int currentPage;
  final bool hasMore;
  final bool isLoadingMore;

  TwodOrderState({
    this.orders = const [],
    this.currentPage = 0,
    this.hasMore = true,
    this.isLoadingMore = false,
  });

  TwodOrderState copyWith({
    List<TwodOrderModel>? orders,
    int? currentPage,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return TwodOrderState(
      orders: orders ?? this.orders,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

final twodOrderRepositoryProvider = Provider<TwodOrderRepository>((ref) {
  return TwodOrderRepository(
    ref.read(databaseProvider),
    ref.read(apiServiceProvider),
  );
});

// Notifier
class TwodOrderNotifier extends AsyncNotifier<TwodOrderState> {
  static const int _pageSize = 100;

  @override
  Future<TwodOrderState> build() async {
    return _fetchOrders(page: 0);
  }

  Future<TwodOrderState> _fetchOrders({required int page}) async {
    final repository = ref.read(twodOrderRepositoryProvider);

    final newOrders = await repository.fetchOrders(page: page, size: _pageSize);

    final hasMore = newOrders.length == _pageSize;

    if (page == 0) {
      return TwodOrderState(
        orders: newOrders,
        currentPage: page,
        hasMore: hasMore,
      );
    } else {
      // Page > 0 ဆိုရင် ယခင်ရှိပြီးသား orders တွေရဲ့အနောက်မှာ သွားပေါင်းပေးမယ်
      final previousState = state.value ?? TwodOrderState();
      return TwodOrderState(
        orders: [...previousState.orders, ...newOrders],
        currentPage: page,
        hasMore: hasMore,
      );
    }
  }

  Future<void> refreshOrders() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return _fetchOrders(page: 0);
    });
  }

  // Infinite Scroll အောက်ခြေရောက်လို့ နောက်တစ်မျက်နှာ ထပ်ခေါ်ရန်
  Future<void> loadNextPage() async {
    final currentState = state.value;

    // လက်ရှိ loading ဖြစ်နေရင် သို့မဟုတ် နောက်ထပ် data မရှိတော့ရင် ထပ်မခေါ်တော့ဘူး
    if (currentState == null ||
        currentState.isLoadingMore ||
        !currentState.hasMore) {
      return;
    }

    // UI မှာ loading progress လေးပြနိုင်အောင် isLoadingMore ကို true လုပ်ပေးမယ်
    state = AsyncData(currentState.copyWith(isLoadingMore: true));

    state = await AsyncValue.guard(() async {
      final nextPage = currentState.currentPage + 1;
      return _fetchOrders(page: nextPage);
    });
  }
}

final twodOrderProvider =
    AsyncNotifierProvider<TwodOrderNotifier, TwodOrderState>(
      () => TwodOrderNotifier(),
    );
