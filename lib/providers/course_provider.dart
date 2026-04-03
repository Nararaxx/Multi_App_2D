import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/network/dio_provider.dart';
import '../features/home/data/local/app_database.dart';
import '../features/home/data/repositories/course_repositories.dart';

// Database Provider
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

// Repository Provider (Dio နဲ့ DB ကို Inject လုပ်ပေးတယ်)
final courseRepositoryProvider = Provider<CourseRepository>((ref) {
  final db = ref.watch(databaseProvider);
  final dio = ref.watch(dioProvider);
  return CourseRepository(db, dio);
});

// UI မှာ ခေါ်သုံးမယ့် Provider
final coursesProvider = FutureProvider<List<Course>>((ref) async {
  final repository = ref.watch(courseRepositoryProvider);
  return repository.fetchCourses();
});
