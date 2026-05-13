import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

// base connectivity stream
final connectivityStatusProvider = StreamProvider<InternetStatus>((ref) {
  return InternetConnection().onStatusChange;
});

// notifier
final connectivityDisplayProvider = StateNotifierProvider<ConnectivityDisplayNotifier, InternetStatus?>((ref) {
  return ConnectivityDisplayNotifier(ref);
});

class ConnectivityDisplayNotifier extends StateNotifier<InternetStatus?> {
  final Ref _ref;
  Timer? _timer;

  ConnectivityDisplayNotifier(this._ref) : super(null) {
    // update state by listening connectivityStatusProvider
    _ref.listen(connectivityStatusProvider, (previous, next) {
      final status = next.value;

      if (status == InternetStatus.disconnected) {
        _timer?.cancel(); // cancel timer if user disconnects before 5 seconds
        state = InternetStatus.disconnected;
      } 
      else if (status == InternetStatus.connected) {
        state = InternetStatus.connected;
        
        // hide ui after showing 5 seconds
        _timer?.cancel();
        _timer = Timer(const Duration(seconds: 5), () {
          state = null;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}