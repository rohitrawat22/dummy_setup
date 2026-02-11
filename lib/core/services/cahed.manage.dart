import 'package:flutter_cache_manager/flutter_cache_manager.dart';

class AppCacheManager {
  static final CacheManager instance = CacheManager(
    Config(
      'app_image_cache',
      stalePeriod: const Duration(days: 10),
      maxNrOfCacheObjects: 200,
    ),
  );
}
