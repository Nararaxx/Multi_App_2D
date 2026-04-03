import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import '../local/app_database.dart';

class CourseRepository {
  final AppDatabase _db;
  final Dio _dio;

  // Dio ကိုပါ အပြင်ကနေ pass လုပ်ပေးရပါမယ်
  CourseRepository(this._db, this._dio);

  Future<List<Course>> fetchCourses() async {
    try {
      // Dio Provider မှာ Base URL ပါပြီးသားမို့ endpoint ပဲရေးရုံပါပဲ
      final response = await _dio.get('/posts');
      final List data = response.data;

      final courses = data.map((e) => Course.fromJson(e)).toList();

      // 2. Cache to Local DB (Offline support)
      // Transaction သုံးတာက ပိုမြန်ပြီး ပိုစိတ်ချရပါတယ် (Batch insert)
      await _db.batch((batch) {
        for (var course in courses) {
          batch.insertAllOnConflictUpdate(_db.courses, [
            CoursesCompanion.insert(
              id: Value(course.id),
              title: course.title,
              body: course.body,
            ),
          ]);
        }
      });

      return courses;
    } catch (e) {
      // 3. Internet မရှိရင် ဒါမှမဟုတ် API error တက်ရင် Local ကနေ ဆွဲထုတ်မယ်
      final localData = await _db.select(_db.courses).get();

      // Local ကနေ ပြန်လာတဲ့ Data ကို Domain Model (Course) အဖြစ် ပြန်ပြောင်းပေးရပါတယ်
      return localData
          .map((e) => Course(id: e.id, title: e.title, body: e.body))
          .toList();
    }
  }
}
