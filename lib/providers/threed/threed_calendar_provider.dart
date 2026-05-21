import 'package:base_2d3d_kit/data/repositories/threed_calendar_repository.dart';
import 'package:base_2d3d_kit/models/threed_calendar_model.dart';
import 'package:base_2d3d_kit/providers/database_provider.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final threedCalendarRepositoryProvider = Provider<ThreedCalendarRepository>((
  ref,
) {
  final db = ref.watch(databaseProvider);
  final apiService = ref.watch(apiServiceProvider);

  return ThreedCalendarRepository(db, apiService);
});

final threedCalendarProvider =
    AsyncNotifierProvider<
      ThreedCalendarNotifier,
      List<ThreedCalendarDataModel>
    >(() => ThreedCalendarNotifier());

class ThreedCalendarNotifier
    extends AsyncNotifier<List<ThreedCalendarDataModel>> {
  @override
  Future<List<ThreedCalendarDataModel>> build() async {
    final currentYear = DateTime.now().year.toString();
    return fetchCalendarByYear(currentYear);
  }

  Future<List<ThreedCalendarDataModel>> fetchCalendarByYear(String year) async {
    state = const AsyncValue.loading();

    final repository = ref.read(threedCalendarRepositoryProvider);

    state = await AsyncValue.guard(() async {
      return await repository.fetchCalendarData(year);
    });

    return state.value ?? [];
  }
}
