import 'package:base_2d3d_kit/data/repositories/transaction_repository.dart';
import 'package:base_2d3d_kit/providers/database_provider.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:base_2d3d_kit/models/transaction_model.dart';

class TransactionState {
  final List<TransactionModel> transactions;
  final int currentPage;
  final bool isLoadingMore;
  final bool hasMore;

  TransactionState({
    required this.transactions,
    required this.currentPage,
    this.isLoadingMore = false,
    this.hasMore = true,
  });

  TransactionState copyWith({
    List<TransactionModel>? transactions,
    int? currentPage,
    bool? isLoadingMore,
    bool? hasMore,
  }) {
    return TransactionState(
      transactions: transactions ?? this.transactions,
      currentPage: currentPage ?? this.currentPage,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}

class TransactionNotifier extends AsyncNotifier<TransactionState> {
  static const int _pageSize = 10;

  @override
  Future<TransactionState> build() async {
    final repository = ref.read(transactionRepositoryProvider);
    final firstPageData = await repository.fetchTransactions(
      page: 0,
      size: _pageSize,
    );

    return TransactionState(
      transactions: firstPageData,
      currentPage: 0,
      hasMore: firstPageData.length == _pageSize,
    );
  }

  Future<void> refreshTransactions() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(transactionRepositoryProvider);
      final firstPageData = await repository.fetchTransactions(
        page: 0,
        size: _pageSize,
      );

      return TransactionState(
        transactions: firstPageData,
        currentPage: 0,
        hasMore: firstPageData.length == _pageSize,
      );
    });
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

    state = await AsyncValue.guard(() async {
      final repository = ref.read(transactionRepositoryProvider);
      final newTransactions = await repository.fetchTransactions(
        page: nextPage,
        size: _pageSize,
      );

      return currentState.copyWith(
        transactions: [...currentState.transactions, ...newTransactions],
        currentPage: nextPage,
        isLoadingMore: false,
        hasMore: newTransactions.length == _pageSize,
      );
    });
  }
}

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  final db = ref.watch(databaseProvider);
  final apiService = ref.watch(apiServiceProvider);

  return TransactionRepository(db, apiService);
});

final transactionProvider =
    AsyncNotifierProvider<TransactionNotifier, TransactionState>(() {
      return TransactionNotifier();
    });
