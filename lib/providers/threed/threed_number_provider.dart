import 'package:base_2d3d_kit/data/repositories/threed_repository.dart';
import 'package:base_2d3d_kit/models/threed_number_model.dart';
import 'package:base_2d3d_kit/providers/database_provider.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ThreedNumberState {
  final List<ThreedNumberModel> numbers;
  final int currentPage;
  final bool isSyncing;
  final Set<String> selectedNumbers;
  final bool isRSelected;

  ThreedNumberState({
    this.numbers = const [],
    this.currentPage = 0,
    this.isSyncing = false,
    this.selectedNumbers = const {},
    this.isRSelected = false,
  });

  ThreedNumberState copyWith({
    List<ThreedNumberModel>? numbers,
    int? currentPage,
    bool? isSyncing,
    Set<String>? selectedNumbers,
    bool? isRSelected,
  }) {
    return ThreedNumberState(
      numbers: numbers ?? this.numbers,
      currentPage: currentPage ?? this.currentPage,
      isSyncing: isSyncing ?? this.isSyncing,
      selectedNumbers: selectedNumbers ?? this.selectedNumbers,
      isRSelected: isRSelected ?? this.isRSelected,
    );
  }
}

final threedNumberRepositoryProvider = Provider<ThreedNumberRepository>((ref) {
  return ThreedNumberRepository(
    ref.read(databaseProvider),
    ref.read(apiServiceProvider),
  );
});


class ThreedNumberNotifier extends AsyncNotifier<ThreedNumberState> {
  @override
  Future<ThreedNumberState> build() async {
    return _fetchByPage(0);
  }

  void toggleR() {
    if (state.value == null) return;
    final currentR = state.value!.isRSelected;
    state = AsyncData(state.value!.copyWith(isRSelected: !currentR));
  }

  void clearAll() {
    if (state.value == null) return;
    state = AsyncData(
      state.value!.copyWith(
        selectedNumbers: const <String>{},
        isRSelected: false,
      ),
    );
  }

  void toggleSelection(String number) {
    final currentSelected = {...state.value?.selectedNumbers ?? <String>{}};

    if (currentSelected.contains(number)) {
      currentSelected.remove(number);
    } else {
      currentSelected.add(number);
    }

    state = AsyncData(state.value!.copyWith(selectedNumbers: currentSelected));
  }

  Future<void> changePage(int page) async {
    final selected = state.value?.selectedNumbers ?? <String>{};
    state = const AsyncLoading();
    final newState = await _fetchByPage(page);
    state = AsyncData(newState.copyWith(selectedNumbers: selected));
  }

  Future<ThreedNumberState> _fetchByPage(int page) async {
    final repository = ref.read(threedNumberRepositoryProvider);
    final numbers = await repository.fetchThreedNumbers(page: page, size: 100);
    return ThreedNumberState(numbers: numbers, currentPage: page);
  }

  Future<void> refresh() async {
    final currentPage = state.value?.currentPage ?? 0;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchByPage(currentPage));
  }

  Future<void> silentSync() async {
    try {
      final currentPage = state.value?.currentPage ?? 0;
      final repository = ref.read(threedNumberRepositoryProvider);
      final numbers = await repository.fetchThreedNumbers(
        page: currentPage,
        size: 100,
      );

      state = AsyncData(
        ThreedNumberState(
          numbers: numbers,
          currentPage: currentPage,
          isSyncing: false,
        ),
      );
    } catch (e) {
      debugPrint("3D Silent Sync Error: $e");
    }
  }
}

// Global Provider
final threedNumberProvider =
    AsyncNotifierProvider<ThreedNumberNotifier, ThreedNumberState>(
      () => ThreedNumberNotifier(),
    );
