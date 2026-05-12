import 'package:base_2d3d_kit/data/repositories/banner_repository.dart';
import 'package:base_2d3d_kit/models/banner_model.dart';
import 'package:base_2d3d_kit/providers/database_provider.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final bannerProvider = FutureProvider<BannerModel>((ref) async {
  final repo = BannerRepository(ref.read(databaseProvider), ref.read(apiServiceProvider));
  return repo.fetchBanner();
});