import 'package:base_2d3d_kit/data/repositories/twod_repository.dart';
import 'package:base_2d3d_kit/models/bett_item_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum TwodPlaceBetStatus { initial, success, failure }

class TwodPlaceBetState {
  final TwodPlaceBetStatus status;
  final Map<String, dynamic>? responseData;
  final String? errorMessage;

  TwodPlaceBetState({required this.status, this.responseData, this.errorMessage});

  TwodPlaceBetState copyWith({
    TwodPlaceBetStatus? status,
    Map<String, dynamic>? responseData,
    String? errorMessage,
  }) {
    return TwodPlaceBetState(
      status: status ?? this.status,
      responseData: responseData ?? this.responseData,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

// 2D Betting အတွက် သိမ်းဆည်း/အကောင်အထည်ဖော်မည့် Notifier
class TwodPlaceBetNotifier extends AsyncNotifier<TwodPlaceBetState> {
  @override
  Future<TwodPlaceBetState> build() async {
    return TwodPlaceBetState(status: TwodPlaceBetStatus.initial);
  }

  Future<void> executePlaceBet({
    required String betDate,
    required String betTime,
    required List<BetItemModel> numberRequests,
  }) async {
    state = const AsyncLoading();

    try {
      final result = await ref
          .read(twodNumberRepositoryProvider)
          .placeBet(betDate, betTime, numberRequests);

      state = AsyncData(
        TwodPlaceBetState(status: TwodPlaceBetStatus.success, responseData: result),
      );
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }

  void resetState() {
    state = AsyncData(TwodPlaceBetState(status: TwodPlaceBetStatus.initial));
  }
}

final twodPlaceBetProvider =
    AsyncNotifierProvider<TwodPlaceBetNotifier, TwodPlaceBetState>(
      () => TwodPlaceBetNotifier(),
    );
