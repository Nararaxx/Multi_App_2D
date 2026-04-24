import 'package:billion_mobile/models/course_model.dart';
import 'package:billion_mobile/services/api_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/local/app_database.dart';
import '../../../data/repositories/course_repositories.dart';

// Database Provider
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

// Repository Provider (Dio နဲ့ DB ကို Inject လုပ်ပေးတယ်)
final courseRepositoryProvider = Provider<CourseRepository>((ref) {
  final db = ref.watch(databaseProvider);
  final api = ref.watch(apiServiceProvider);
  return CourseRepository(db, api);
});

// UI မှာ ခေါ်သုံးမယ့် Provider
final coursesProvider = FutureProvider<List<CourseModel>>((ref) async {
  final repository = ref.watch(courseRepositoryProvider);
  return repository.fetchCourses();
});
