import 'package:flutter_riverpod/flutter_riverpod.dart';

class TwodNumberState {
  final List<String> numbers;
  final Set<String> selectedNumbers;
  final bool isRSelected;

  TwodNumberState({
    this.numbers = const [],
    this.selectedNumbers = const {},
    this.isRSelected = false,
  });

  TwodNumberState copyWith({
    List<String>? numbers,
    Set<String>? selectedNumbers,
    bool? isRSelected,
  }) {
    return TwodNumberState(
      numbers: numbers ?? this.numbers,
      selectedNumbers: selectedNumbers ?? this.selectedNumbers,
      isRSelected: isRSelected ?? this.isRSelected,
    );
  }
}

class TwodNumberNotifier extends Notifier<TwodNumberState> {
  @override
  TwodNumberState build() {
    return TwodNumberState(
      numbers: _generate00To99(),
    );
  }

  List<String> _generate00To99() {
    return List.generate(100, (index) {
      return index.toString().padLeft(2, '0');
    });
  }

  void toggleR() {
    state = state.copyWith(isRSelected: !state.isRSelected);
  }

  void clearAll() {
    state = state.copyWith(
      selectedNumbers: const <String>{},
      isRSelected: false,
    );
  }

  void toggleSelection(String number) {
    final currentSelected = {...state.selectedNumbers};

    if (currentSelected.contains(number)) {
      currentSelected.remove(number);
    } else {
      currentSelected.add(number);
    }

    state = state.copyWith(selectedNumbers: currentSelected);
  }

  void selectMultipleNumbers(List<String> numbersToSelect) {
    final currentSelected = {...state.selectedNumbers};
    currentSelected.addAll(numbersToSelect);
    state = state.copyWith(selectedNumbers: currentSelected);
  }
}

final twodNumberProvider = NotifierProvider<TwodNumberNotifier, TwodNumberState>(
  () => TwodNumberNotifier(),
);