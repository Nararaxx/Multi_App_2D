import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:base_2d3d_kit/models/payment_method_model.dart';
import 'package:base_2d3d_kit/data/repositories/payment_method_repository.dart';
import 'package:base_2d3d_kit/providers/database_provider.dart';
import 'package:base_2d3d_kit/services/api_service.dart';

class PaymentMethodState {
  final List<PaymentMethodModel> paymentMethods;
  final bool isSyncing;

  PaymentMethodState({
    this.paymentMethods = const [],
    this.isSyncing = false,
  });

  PaymentMethodState copyWith({
    List<PaymentMethodModel>? paymentMethods,
    bool? isSyncing,
  }) {
    return PaymentMethodState(
      paymentMethods: paymentMethods ?? this.paymentMethods,
      isSyncing: isSyncing ?? this.isSyncing,
    );
  }
}

class PaymentMethodNotifier extends AsyncNotifier<PaymentMethodState> {
  @override
  Future<PaymentMethodState> build() async {
    return _fetchPaymentMethods();
  }

  Future<PaymentMethodState> _fetchPaymentMethods() async {
    final repository = ref.read(paymentMethodRepositoryProvider);
    final methods = await repository.fetchPaymentMethods();
    return PaymentMethodState(paymentMethods: methods);
  }

  Future<void> refreshPaymentMethods() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return _fetchPaymentMethods();
    });
  }

  Future<void> silentSync() async {
    try {
      final repository = ref.read(paymentMethodRepositoryProvider);
      final methods = await repository.fetchPaymentMethods();
      state = AsyncData(PaymentMethodState(paymentMethods: methods));
    } catch (e) {
      debugPrint("Payment Method Silent Sync Failed: $e");
    }
  }
}

// Repository Provider
final paymentMethodRepositoryProvider = Provider<PaymentMethodRepository>((ref) {
  return PaymentMethodRepository(
    ref.read(databaseProvider), 
    ref.read(apiServiceProvider),
  );
});

// State Notifier Provider
final paymentMethodProvider = AsyncNotifierProvider<PaymentMethodNotifier, PaymentMethodState>(
  () => PaymentMethodNotifier(),
);