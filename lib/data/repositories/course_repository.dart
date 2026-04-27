import 'package:billion_mobile/models/course_model.dart';
import 'package:billion_mobile/services/api_service.dart';
import 'package:drift/drift.dart';
import '../local/app_database.dart';

class CourseRepository {
  final AppDatabase _db;
  final ApiService _apiService;

  CourseRepository(this._db, this._apiService);

  Future<List<CourseModel>> fetchCourses() async {
    try {
      // 1. Fetch from API using Service Layer
      final response = await _apiService.get(
        '/posts',
        queryParameters: {'_limit': 10},
      );
      final List data = response.data;

      // 2. Map to Domain Model
      final courses = data.map((e) => CourseModel.fromJson(e)).toList();

      // 3. Cache to Local Database (Drift)
      await _syncLocalDatabase(courses);

      return courses;
    } catch (e) {
      return await _fetchFromLocal();
    }
  }

  // Helper: Sync remote data to Drift
  Future<void> _syncLocalDatabase(List<CourseModel> courses) async {
    await _db.batch((batch) {
      for (var model in courses) {
        batch.insertAllOnConflictUpdate(_db.courses, [
          CoursesCompanion.insert(
            id: Value(model.id),
            title: model.title,
            body: model.body,
          ),
        ]);
      }
    });
  }

  // Helper: Get local data
  Future<List<CourseModel>> _fetchFromLocal() async {
    final localData = await _db.select(_db.courses).get();
    return localData.map((dbRow) {
      return CourseModel(id: dbRow.id, title: dbRow.title, body: dbRow.body);
    }).toList();
  }
}