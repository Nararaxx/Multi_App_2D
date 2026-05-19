import 'package:base_2d3d_kit/models/banner_model.dart';
import 'package:base_2d3d_kit/providers/database_provider.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../local/app_database.dart';

class BannerRepository {
  final AppDatabase _db;
  final ApiService _apiService;

  BannerRepository(this._db, this._apiService);

  Future<BannerModel> fetchBanner() async {
    try {
      final response = await _apiService.get('/user/home/banner');
      final Map<String, dynamic> data = response.data["data"];
      final bannerModel = BannerModel.fromJson(data);

      await _syncLocalDatabase(bannerModel);
      return bannerModel;
    } catch (e) {
      return await _fetchFromLocal();
    }
  }

  Future<void> _syncLocalDatabase(BannerModel model) async {
    await _db.transaction(() async {
      await _db.delete(_db.banners).go();

      // ၂။ Batch အသုံးပြုပြီး အသစ်တွေကို တစ်ပြိုင်တည်း ထည့်မယ်
      await _db.batch((batch) {
        for (var item in model.banners) {
          batch.insert(
            _db.banners,
            BannersCompanion.insert(
              imgUrl: item.imgUrl,
              link: item.link,
              // common content ကို row တိုင်းမှာ သိမ်းထားလိုက်ပါတယ်
              content: Value(model.content),
            ),
          );
        }
      });
    });
  }

  Future<BannerModel> _fetchFromLocal() async {
    final localData = await _db.select(_db.banners).get();

    if (localData.isEmpty) {
      return BannerModel(content: "", banners: []);
    }

    final bannerList = localData.map((dbRow) {
      return BannerItem(imgUrl: dbRow.imgUrl, link: dbRow.link);
    }).toList();

    return BannerModel(
      content: localData.first.content ?? "",
      banners: bannerList,
    );
  }
}

final bannerRepositoryProvider = Provider<BannerRepository>((ref) {
  final db = ref.watch(databaseProvider);
  final api = ref.watch(apiServiceProvider);
  return BannerRepository(db, api);
});
