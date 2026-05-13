import 'package:base_2d3d_kit/core/utils/bettting_logic.dart';
import 'package:base_2d3d_kit/models/bett_item_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final threedBetProvider =
    NotifierProvider<ThreedBetNotifier, List<BetItemModel>>(
      () => ThreedBetNotifier(),
    );

class ThreedBetNotifier extends Notifier<List<BetItemModel>> {
  @override
  List<BetItemModel> build() => [];

  void addBet({
    required String number,
    required int amount,
    required bool isR,
  }) {
    List<String> numbersToAdd = isR
        ? BetttingLogic.generatePermutations(number)
        : [number];

    final currentList = [...state];

    for (var num in numbersToAdd) {
      bool isExists = currentList.any((item) => item.betNumber == num);

      if (!isExists) {
        currentList.add(BetItemModel(betNumber: num, betAmount: amount));
      }
    }

    state = currentList;
  }

  void updateBetAmount(String number, int newAmount) {
    state = [
      for (final item in state)
        if (item.betNumber == number)
          item.copyWith(betAmount: newAmount)
        else
          item,
    ];
  }

  void removeBet(String number) {
    state = state.where((item) => item.betNumber != number).toList();
  }

  void clearAll() {
    state = [];
  }

  int get totalAmount => state.fold(0, (sum, item) => sum + item.betAmount);
}
