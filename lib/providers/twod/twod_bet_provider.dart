import 'package:base_2d3d_kit/core/utils/bettting_logic.dart';
import 'package:base_2d3d_kit/models/bett_item_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final twodBetProvider = NotifierProvider<TwodBetNotifier, List<BetItemModel>>(
  () => TwodBetNotifier(),
);

class TwodBetNotifier extends Notifier<List<BetItemModel>> {
  @override
  List<BetItemModel> build() => [];

  void addBet({
    required String number,
    required int amount,
    required bool isR,
  }) {
    List<String> numbersToAdd = isR
        ? BetttingLogic.generate2DPermutations(number)
        : [number];

    final currentList = [...state];

    for (var num in numbersToAdd) {
      currentList.add(BetItemModel(betNumber: num, betAmount: amount));
      // bool isExists = currentList.any((item) => item.betNumber == num);

      // if (!isExists) {
      //   currentList.add(BetItemModel(betNumber: num, betAmount: amount));
      // }
    }

    state = currentList;
  }

  void addMultipleBets({
    required List<String> numbers,
    required int amount,
    required bool isR,
  }) {
    final currentList = [...state];

    final List<String> allNumbersToAdd = [];
    for (var num in numbers) {
      if (isR) {
        allNumbersToAdd.addAll(BetttingLogic.generate2DPermutations(num));
      } else {
        allNumbersToAdd.add(num);
      }
    }

    final uniqueNumbersToAdd = allNumbersToAdd.toSet().toList();

    for (var num in uniqueNumbersToAdd) {
      currentList.add(BetItemModel(betNumber: num, betAmount: amount));
      // bool isExists = currentList.any((item) => item.betNumber == num);

      // if (!isExists) {
      //   currentList.add(BetItemModel(betNumber: num, betAmount: amount));
      // }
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
