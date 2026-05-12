import 'package:base_2d3d_kit/models/live_data_model.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final live2dStreamProvider = StreamProvider.autoDispose<LiveDataModel>((ref) {
  final apiService = ref.read(apiServiceProvider);
  return apiService.getLiveStream("/user/live-data/stream");
});