import 'dart:async';
import 'package:base_2d3d_kit/data/repositories/payment_account_repository.dart';
import 'package:base_2d3d_kit/models/payment_account_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:base_2d3d_kit/providers/database_provider.dart';
import 'package:base_2d3d_kit/services/api_service.dart';

class PaymentAccountState {
  final List<PaymentAccountModel> paymentAccounts;
  final bool isSyncing;

  PaymentAccountState({
    this.paymentAccounts = const [],
    this.isSyncing = false,
  });

  PaymentAccountState copyWith({
    List<PaymentAccountModel>? paymentAccounts,
    bool? isSyncing,
  }) {
    return PaymentAccountState(
      paymentAccounts: paymentAccounts ?? this.paymentAccounts,
      isSyncing: isSyncing ?? this.isSyncing,
    );
  }
}

class PaymentAccountNotifier extends AsyncNotifier<PaymentAccountState> {
  @override
  Future<PaymentAccountState> build() async {
    return PaymentAccountState();
  }

  Future<PaymentAccountState> _fetchPaymentMethods(
    String paymentMethodId,
  ) async {
    final repository = ref.read(paymentAccountRepositoryProvider);
    final methods = await repository.fetchPaymentAccounts(paymentMethodId);
    return PaymentAccountState(paymentAccounts: methods);
  }

  Future<void> refreshPaymentMethods(String paymentMethodId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return _fetchPaymentMethods(paymentMethodId);
    });
  }

  Future<void> silentSync(String paymentMethodId) async {
    try {
      final repository = ref.read(paymentAccountRepositoryProvider);
      final accounts = await repository.fetchPaymentAccounts(paymentMethodId);
      state = AsyncData(PaymentAccountState(paymentAccounts: accounts));
    } catch (e) {
      debugPrint("Payment Method Silent Sync Failed: $e");
    }
  }
}

// Repository Provider
final paymentAccountRepositoryProvider = Provider<PaymentAccountRepository>((
  ref,
) {
  return PaymentAccountRepository(
    ref.read(databaseProvider),
    ref.read(apiServiceProvider),
  );
});

// State Notifier Provider
final paymentAccountProvider =
    AsyncNotifierProvider<PaymentAccountNotifier, PaymentAccountState>(
      () => PaymentAccountNotifier(),
    );
