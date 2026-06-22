import 'package:flutter_dotenv/flutter_dotenv.dart';

enum Environment {
  development,
  staging,
  production,
}

class AppConfig {
  factory AppConfig.fromEnvironment() {
    return AppConfig(
      environment: Environment.values.firstWhere(
        (env) => env.name == dotenv.env['ENVIRONMENT']?.toLowerCase(),
        orElse: () => Environment.development,
      ),
      osrmBaseUrl: dotenv.env['OSRM_BASE_URL'] ?? 'https://router.project-osrm.org',
      photonApiUrl: dotenv.env['PHOTON_SEARCH_API'] ?? 'https://photon.komoot.io',
      nominatimApiUrl: dotenv.env['NOMINATIM_API'] ?? 'https://nominatim.openstreetmap.org',
      bleScanTimeout: int.tryParse(dotenv.env['BLE_SCAN_TIMEOUT'] ?? '') ?? 30000,
      bleConnectionTimeout: int.tryParse(dotenv.env['BLE_CONNECTION_TIMEOUT'] ?? '') ?? 15000,
      bleMtuSize: int.tryParse(dotenv.env['BLE_MTU_SIZE'] ?? '') ?? 512,
      gpsUpdateInterval: int.tryParse(dotenv.env['GPS_UPDATE_INTERVAL'] ?? '') ?? 1000,
      gpsMinDistance: double.tryParse(dotenv.env['GPS_MIN_DISTANCE'] ?? '') ?? 5.0,
      backgroundUpdateInterval: int.tryParse(dotenv.env['BACKGROUND_UPDATE_INTERVAL'] ?? '') ?? 30000,
      mapTileUrl: dotenv.env['MAP_TILE_URL'] ?? 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
      mapCacheSize: int.tryParse(dotenv.env['MAP_CACHE_SIZE'] ?? '') ?? 50000000,
      databaseVersion: int.tryParse(dotenv.env['DATABASE_VERSION'] ?? '') ?? 1,
      cacheValidityHours: int.tryParse(dotenv.env['CACHE_VALIDITY_HOURS'] ?? '') ?? 24,
      enableOfflineRouting: dotenv.env['ENABLE_OFFLINE_ROUTING'] == 'true',
      enableVoiceGuidance: dotenv.env['ENABLE_VOICE_GUIDANCE'] == 'true',
      enableAnalytics: dotenv.env['ENABLE_ANALYTICS'] == 'true',
      logLevel: dotenv.env['LOG_LEVEL'] ?? 'INFO',
    );
  }

  const AppConfig({
    required this.environment,
    required this.osrmBaseUrl,
    required this.photonApiUrl,
    required this.nominatimApiUrl,
    required this.bleScanTimeout,
    required this.bleConnectionTimeout,
    required this.bleMtuSize,
    required this.gpsUpdateInterval,
    required this.gpsMinDistance,
    required this.backgroundUpdateInterval,
    required this.mapTileUrl,
    required this.mapCacheSize,
    required this.databaseVersion,
    required this.cacheValidityHours,
    required this.enableOfflineRouting,
    required this.enableVoiceGuidance,
    required this.enableAnalytics,
    required this.logLevel,
  });

  final Environment environment;
  final String osrmBaseUrl;
  final String photonApiUrl;
  final String nominatimApiUrl;
  final int bleScanTimeout;
  final int bleConnectionTimeout;
  final int bleMtuSize;
  final int gpsUpdateInterval;
  final double gpsMinDistance;
  final int backgroundUpdateInterval;
  final String mapTileUrl;
  final int mapCacheSize;
  final int databaseVersion;
  final int cacheValidityHours;
  final bool enableOfflineRouting;
  final bool enableVoiceGuidance;
  final bool enableAnalytics;
  final String logLevel;

  bool get isProduction => environment == Environment.production;
  bool get isDevelopment => environment == Environment.development;
  bool get isStaging => environment == Environment.staging;

  Duration get bleScanTimeoutDuration => Duration(milliseconds: bleScanTimeout);
  Duration get bleConnectionTimeoutDuration => Duration(milliseconds: bleConnectionTimeout);
  Duration get gpsUpdateIntervalDuration => Duration(milliseconds: gpsUpdateInterval);
  Duration get backgroundUpdateIntervalDuration => Duration(milliseconds: backgroundUpdateInterval);
  Duration get cacheValidityDuration => Duration(hours: cacheValidityHours);
}
