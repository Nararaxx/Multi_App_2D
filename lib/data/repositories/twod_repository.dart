import 'package:base_2d3d_kit/models/bett_item_model.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TwodNumberRepository {
  final ApiService _apiService;

  TwodNumberRepository(this._apiService);

  Future<Map<String, dynamic>> placeBet(
    String betDate,
    String betTime,
    List<BetItemModel> numberRequests,
  ) async {
    try {
      final response = await _apiService.post(
        '/user/bet/two-d/create',
        data: {
          'betDate': betDate,
          'betTime': betTime,
          'numberRequests': numberRequests.map((e) => e.toJson()).toList(),
        },
      );
      return Map<String, dynamic>.from(response.data);
    } catch (e, _) {
      rethrow;
    }
  }
}

final twodNumberRepositoryProvider = Provider<TwodNumberRepository>((ref) {
  final apiService = ref.read(apiServiceProvider);
  return TwodNumberRepository(apiService);
});
