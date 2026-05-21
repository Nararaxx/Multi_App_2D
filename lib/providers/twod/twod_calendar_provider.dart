import 'package:base_2d3d_kit/data/repositories/twod_calendar_repository.dart';
import 'package:base_2d3d_kit/models/twod_calendar_data_model.dart';
import 'package:base_2d3d_kit/providers/database_provider.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final twodCalendarRepositoryProvider = Provider<TwodCalendarRepository>((ref) {
  final db = ref.watch(databaseProvider); 
  final apiService = ref.watch(apiServiceProvider);
  
  return TwodCalendarRepository(db, apiService);
});

final twodCalendarProvider = AsyncNotifierProvider<TwodCalendarNotifier, List<TwodCalendarDataModel>>(
  () => TwodCalendarNotifier(),
);

class TwodCalendarNotifier extends AsyncNotifier<List<TwodCalendarDataModel>> {
  
  @override
  Future<List<TwodCalendarDataModel>> build() async {
    final currentMonth = _getCurrentMonthString();
    return fetchCalendarByMonth(currentMonth);
  }

  Future<List<TwodCalendarDataModel>> fetchCalendarByMonth(String month) async {
    state = const AsyncValue.loading();
    
    final repository = ref.read(twodCalendarRepositoryProvider);

    state = await AsyncValue.guard(() async {
      return await repository.fetchCalendarData(month);
    });
    return state.value ?? [];
  }

  String _getCurrentMonthString() {
    final now = DateTime.now();
    final monthStr = now.month < 10 ? '0${now.month}' : '${now.month}';
    return '${now.year}-$monthStr';
  }
}