import 'package:base_2d3d_kit/data/repositories/twod_repository.dart';
import 'package:base_2d3d_kit/models/bett_item_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum PlaceBetStatus { initial, success, failure }

class PlaceBetState {
  final PlaceBetStatus status;
  final Map<String, dynamic>? responseData;
  final String? errorMessage;

  PlaceBetState({required this.status, this.responseData, this.errorMessage});

  PlaceBetState copyWith({
    PlaceBetStatus? status,
    Map<String, dynamic>? responseData,
    String? errorMessage,
  }) {
    return PlaceBetState(
      status: status ?? this.status,
      responseData: responseData ?? this.responseData,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

// 2D Betting အတွက် သိမ်းဆည်း/အကောင်အထည်ဖော်မည့် Notifier
class TwodPlaceBetNotifier extends AsyncNotifier<PlaceBetState> {
  @override
  Future<PlaceBetState> build() async {
    return PlaceBetState(status: PlaceBetStatus.initial);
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
        PlaceBetState(status: PlaceBetStatus.success, responseData: result),
      );
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }

  void resetState() {
    state = AsyncData(PlaceBetState(status: PlaceBetStatus.initial));
  }
}

final twodPlaceBetProvider =
    AsyncNotifierProvider<TwodPlaceBetNotifier, PlaceBetState>(
      () => TwodPlaceBetNotifier(),
    );
