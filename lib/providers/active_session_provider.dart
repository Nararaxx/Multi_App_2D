import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:base_2d3d_kit/models/session_model.dart';

class ActiveSessionState {
  final String? betDate;
  final String? nextSessionDate;
  final SessionStatus? status;

  ActiveSessionState({
    this.betDate,
    this.nextSessionDate,
    this.status,
  });

  ActiveSessionState.initial()
      : betDate = null,
        nextSessionDate = null,
        status = null;
}

class ActiveSessionNotifier extends Notifier<ActiveSessionState> {
  @override
  ActiveSessionState build() {
    return ActiveSessionState.initial();
  }

  void updateActiveSession({
    required String? betDate,
    required String? nextSessionDate,
    required SessionStatus? status,
  }) {
    state = ActiveSessionState(
      betDate: betDate,
      nextSessionDate: nextSessionDate,
      status: status,
    );
  }

  // လိုအပ်ရင် reset ချဖို့ function
  void clear() {
    state = ActiveSessionState.initial();
  }
}

// Global Provider
final activeSessionProvider =
    NotifierProvider<ActiveSessionNotifier, ActiveSessionState>(() {
  return ActiveSessionNotifier();
});