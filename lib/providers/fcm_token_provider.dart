import 'package:base_2d3d_kit/core/storage/local_storage.dart';
import 'package:flutter_riverpod/legacy.dart';

final fcmTokenProvider = StateProvider<String?>((ref) {
  return LocalStorage.getFCMToken();
});