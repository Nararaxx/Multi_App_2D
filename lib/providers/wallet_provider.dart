import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:base_2d3d_kit/data/repositories/wallet_repository.dart';

enum WalletActionStatus { initial, success, failure }

class WalletState {
  final WalletActionStatus status;
  final Map<String, dynamic>? responseData;

  WalletState({required this.status, this.responseData});
}

class WalletNotifier extends AsyncNotifier<WalletState> {
  @override
  Future<WalletState> build() async {
    return WalletState(status: WalletActionStatus.initial);
  }

  Future<void> executeCashIn({
    required int amount,
    required int paymentAccountId,
    required String transactionDateTime,
    required String transactionId,
    required String accountName,
    required String accountNumber,
  }) async {
    state = const AsyncLoading();

    try {
      final result = await ref
          .read(walletRepositoryProvider)
          .cashIn(
            amount: amount,
            paymentAccountId: paymentAccountId,
            transactionDateTime: transactionDateTime,
            transactionId: transactionId,
            accountName: accountName,
            accountNumber: accountNumber,
          );

      state = AsyncData(
        WalletState(status: WalletActionStatus.success, responseData: result),
      );
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }

  Future<void> executeCashOut({
    required int amount,
    required String paymentMethodId,
    required String accountName,
    required String accountNumber,
    required String password,
  }) async {
    state = const AsyncLoading();

    try {
      final result = await ref
          .read(walletRepositoryProvider)
          .cashOut(
            amount: amount,
            paymentMethodId: paymentMethodId,
            accountName: accountName,
            accountNumber: accountNumber,
            password: password,
          );

      state = AsyncData(
        WalletState(status: WalletActionStatus.success, responseData: result),
      );
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }

  void resetState() {
    state = AsyncData(WalletState(status: WalletActionStatus.initial));
  }
}

// Wallet AsyncNotifier Provider
final walletProvider = AsyncNotifierProvider<WalletNotifier, WalletState>(
  () => WalletNotifier(),
);
