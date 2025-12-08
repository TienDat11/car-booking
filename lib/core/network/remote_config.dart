// Package imports:
import 'package:flutter_dotenv/flutter_dotenv.dart';

class RemoteConfig {
  static final kBaseURL = '${dotenv.env['BASE_URL']}';
  static final kMap4DBaseURL = '${dotenv.env['MAP_4D_BASE_URL']}';
  static final kMap4DAPIKey = '${dotenv.env['MAP_4D_API_KEY']}';

  static final locationToken = '${dotenv.env['MAP_ACCESS_TOKENS']}';
  static final kPreviewEnabled =
      bool.parse('${dotenv.env['RESPONSIVE_ENABLED']}');

  static final kGoongBaseURL = '${dotenv.env['GOONG_BASE_URL']}';
  static final kGoongAPIKey = '${dotenv.env['GOONG_API_KEY']}';
  static final kGoongMapKey = '${dotenv.env['GOONG_MAP_KEY']}';
  static final kGoongTilesURL = '${dotenv.env['GOONG_TILES_URL']}';

  // Goong uses Vector Tiles (Mapbox GL style), not raster PNG
  // For flutter_map we need raster tiles, using OpenStreetMap as fallback
  // TODO: Migrate to mapbox_gl package for proper Goong vector tiles support
  static String get goongTileUrl =>
      'https://tile.openstreetmap.org/{z}/{x}/{y}.png';
  
  // Goong Style URL for mapbox_gl (future use)
  static String get goongStyleUrl =>
      '$kGoongTilesURL/assets/goong_map_web.json?api_key=$kGoongMapKey';
}
