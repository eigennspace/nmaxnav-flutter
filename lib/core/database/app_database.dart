import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

// Table definitions

@DataClassName('FavoriteData')
class Favorites extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get address => text()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  TextColumn get type => text().withDefault(const Constant('location'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  TextColumn get notes => text().nullable()();
}

@DataClassName('RideData')
class RideHistory extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get startName => text()();
  TextColumn get endName => text()();
  RealColumn get startLat => real()();
  RealColumn get startLon => real()();
  RealColumn get endLat => real()();
  RealColumn get endLon => real()();
  IntColumn get distance => integer()();
  IntColumn get duration => integer()();
  DateTimeColumn get startTime => dateTime()();
  DateTimeColumn get endTime => dateTime().nullable()();
  TextColumn get routeJson => text().nullable()();
  RealColumn get averageSpeed => real().nullable()();
  TextColumn get navigationData => text().nullable()();
  BoolColumn get completed => boolean().withDefault(const Constant(false))();
}

@DataClassName('SearchHistoryData')
class SearchHistory extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get query => text()();
  TextColumn get resultJson => text()();
  DateTimeColumn get timestamp => dateTime().withDefault(currentDateAndTime)();
  TextColumn get locationType => text().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
}

@DataClassName('BleDeviceData')
class BleDevices extends Table {
  TextColumn get deviceId => text()();
  TextColumn get name => text()();
  DateTimeColumn get lastConnected => dateTime()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  IntColumn get rssi => integer().nullable()();
  TextColumn get serviceUuid => text().nullable()();
  DateTimeColumn get firstDiscovered => dateTime().withDefault(currentDateAndTime)();
  IntColumn get connectionCount => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {deviceId};
}

@DataClassName('SettingsData')
class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {key};
}

@DataClassName('CachedRouteData')
class CachedRoutes extends Table {
  TextColumn get id => text()();
  RealColumn get startLat => real()();
  RealColumn get startLon => real()();
  RealColumn get endLat => real()();
  RealColumn get endLon => real()();
  TextColumn get profile => text().withDefault(const Constant('driving'))();
  TextColumn get polyline => text()();
  IntColumn get distance => integer()();
  IntColumn get duration => integer()();
  TextColumn get instructionsJson => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get expiresAt => dateTime()();
  IntColumn get accessCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastAccessed => dateTime().nullable()();
}

@DriftDatabase(tables: [
  Favorites,
  RideHistory,
  SearchHistory,
  BleDevices,
  Settings,
  CachedRoutes,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase(QueryExecutor e) : super(e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
        await _insertDefaultSettings();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Handle future migrations
        if (from == 1 && to == 2) {
          // Example: Add new column
        }
      },
    );
  }

  // Favorite location queries
  Future<List<FavoriteData>> getAllFavorites() => select(favorites).get();
  Future<FavoriteData?> getFavoriteById(int id) =>
      (select(favorites)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  Future<List<FavoriteData>> getFavoritesByType(String type) =>
      (select(favorites)..where((tbl) => tbl.type.equals(type))).get();

  Future<int> insertFavorite(FavoritesCompanion favorite) =>
      into(favorites).insert(favorite);
  Future<bool> updateFavorite(FavoriteData favorite) =>
      update(favorites).replace(favorite);
  Future<int> deleteFavorite(int id) =>
      (delete(favorites)..where((tbl) => tbl.id.equals(id))).go();

  // Ride history queries
  Future<List<RideData>> getAllRides({int? limit}) {
    final query = select(rideHistory)..orderBy([(tbl) => OrderingTerm.desc(tbl.startTime)]);
    if (limit != null) {
      query.limit(limit);
    }
    return query.get();
  }

  Future<RideData?> getRideById(int id) =>
      (select(rideHistory)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();

  Future<List<RideData>> getCompletedRides({int? limit}) =>
      (select(rideHistory)
        ..where((tbl) => tbl.completed.equals(true))
        ..orderBy([(tbl) => OrderingTerm.desc(tbl.startTime)])
        ..limit(limit ?? 100)).get();

  Future<int> insertRide(RideHistoryCompanion ride) =>
      into(rideHistory).insert(ride);
  Future<bool> updateRide(RideData ride) =>
      update(rideHistory).replace(ride);
  Future<int> deleteRide(int id) =>
      (delete(rideHistory)..where((tbl) => tbl.id.equals(id))).go();
  Future<int> deleteOldRides(DateTime cutoffDate) =>
      (delete(rideHistory)..where((tbl) => tbl.startTime.isSmallerThanValue(cutoffDate))).go();

  // Search history queries
  Future<List<SearchHistoryData>> getRecentSearches({int limit = 10}) =>
      (select(searchHistory)
        ..orderBy([(tbl) => OrderingTerm.desc(tbl.timestamp)])
        ..limit(limit)).get();

  Future<List<SearchHistoryData>> searchHistoryByQuery(String query) =>
      (select(searchHistory)..where((tbl) => tbl.query.contains(query))).get();

  Future<int> insertSearchHistory(SearchHistoryCompanion search) =>
      into(searchHistory).insert(search);
  Future<int> deleteSearchHistory(int id) =>
      (delete(searchHistory)..where((tbl) => tbl.id.equals(id))).go();
  Future<int> clearOldSearches(DateTime cutoffDate) =>
      (delete(searchHistory)..where((tbl) => tbl.timestamp.isSmallerThanValue(cutoffDate))).go();
  Future<int> clearAllSearches() => delete(searchHistory).go();

  // BLE device queries
  Future<List<BleDeviceData>> getAllDevices() => select(bleDevices).get();
  Future<BleDeviceData?> getDevice(String deviceId) =>
      (select(bleDevices)..where((tbl) => tbl.deviceId.equals(deviceId))).getSingleOrNull();
  Future<List<BleDeviceData>> getFavoriteDevices() =>
      (select(bleDevices)..where((tbl) => tbl.isFavorite.equals(true))).get();
  Future<BleDeviceData?> getLastConnectedDevice() =>
      (select(bleDevices)..orderBy([(tbl) => OrderingTerm.desc(tbl.lastConnected)])).getSingleOrNull();

  Future<int> insertDevice(BleDevicesCompanion device) =>
      into(bleDevices).insert(device);
  Future<bool> updateDevice(BleDeviceData device) =>
      update(bleDevices).replace(device);
  Future<int> deleteDevice(String deviceId) =>
      (delete(bleDevices)..where((tbl) => tbl.deviceId.equals(deviceId))).go();
  Future<int> updateLastConnected(String deviceId, DateTime lastConnected) =>
      (update(bleDevices)..where((tbl) => tbl.deviceId.equals(deviceId)))
          .write(BleDevicesCompanion(lastConnected: Value(lastConnected)));
  Future<int> incrementConnectionCount(String deviceId) async {
    final device = await getDevice(deviceId);
    if (device == null) return 0;
    return (update(bleDevices)..where((tbl) => tbl.deviceId.equals(deviceId)))
        .write(BleDevicesCompanion(connectionCount: Value(device.connectionCount + 1)));
  }

  // Settings queries
  Future<List<SettingsData>> getAllSettings() => select(settings).get();
  Future<SettingsData?> getSetting(String key) =>
      (select(settings)..where((tbl) => tbl.key.equals(key))).getSingleOrNull();

  Future<String?> getSettingValue(String key) async {
    final setting = await getSetting(key);
    return setting?.value;
  }

  Future<int> insertSetting(SettingsCompanion setting) =>
      into(settings).insert(setting);
  Future<int> updateSetting(String key, String value) =>
      (update(settings)..where((tbl) => tbl.key.equals(key)))
          .write(SettingsCompanion(value: Value(value), updatedAt: Value(DateTime.now())));
  Future<int> deleteSetting(String key) =>
      (delete(settings)..where((tbl) => tbl.key.equals(key))).go();

  // Cached route queries
  Future<CachedRouteData?> getCachedRoute(String id) =>
      (select(cachedRoutes)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();

  Future<List<CachedRouteData>> getExpiredRoutes() =>
      (select(cachedRoutes)..where((tbl) => tbl.expiresAt.isSmallerThanValue(DateTime.now()))).get();

  Future<int> insertCachedRoute(CachedRoutesCompanion route) =>
      into(cachedRoutes).insert(route);
  Future<bool> updateCachedRoute(CachedRouteData route) =>
      update(cachedRoutes).replace(route);
  Future<int> deleteCachedRoute(String id) =>
      (delete(cachedRoutes)..where((tbl) => tbl.id.equals(id))).go();
  Future<int> clearExpiredRoutes() async {
    final expiredRoutes = await getExpiredRoutes();
    if (expiredRoutes.isEmpty) return 0;
    return (delete(cachedRoutes)..where((tbl) => tbl.id.isIn(expiredRoutes.map((r) => r.id)))).go();
  }
  Future<int> incrementRouteAccessCount(String id) async {
    final currentCount = await (select(cachedRoutes)..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
    if (currentCount == null) return 0;
    return (update(cachedRoutes)..where((tbl) => tbl.id.equals(id)))
        .write(CachedRoutesCompanion(
          accessCount: Value(currentCount.accessCount + 1),
          lastAccessed: Value(DateTime.now()),
        ));
  }

  // Utility methods
  Future<void> _insertDefaultSettings() async {
    // Insert default settings
    final defaults = [
      'theme_mode:dark',
      'language:en',
      'distance_unit:metric',
      'voice_guidance:false',
      'auto_reroute:true',
      'map_style:standard',
      'ble_auto_connect:true',
      'location_tracking:true',
      'cache_enabled:true',
      'analytics_enabled:true',
    ];

    for (final setting in defaults) {
      final parts = setting.split(':');
      if (parts.length == 2) {
        await insertSetting(SettingsCompanion(
          key: Value(parts[0]),
          value: Value(parts[1]),
        ));
      }
    }
  }

  Future<int> clearAllTables() async {
    int totalDeleted = 0;
    totalDeleted += await delete(favorites).go();
    totalDeleted += await delete(rideHistory).go();
    totalDeleted += await delete(searchHistory).go();
    totalDeleted += await delete(bleDevices).go();
    totalDeleted += await delete(cachedRoutes).go();
    return totalDeleted;
  }

  Future<DatabaseStats> getDatabaseStats() async {
    final favoriteCount = await getAllFavorites().then((list) => list.length);
    final rideCount = await getAllRides().then((list) => list.length);
    final searchCount = await getRecentSearches(limit: 1000).then((list) => list.length);
    final deviceCount = await getAllDevices().then((list) => list.length);
    final routeCount = await select(cachedRoutes).get().then((list) => list.length);

    return DatabaseStats(
      favorites: favoriteCount,
      rides: rideCount,
      searches: searchCount,
      devices: deviceCount,
      cachedRoutes: routeCount,
    );
  }
}

// Database statistics
class DatabaseStats {
  final int favorites;
  final int rides;
  final int searches;
  final int devices;
  final int cachedRoutes;

  const DatabaseStats({
    required this.favorites,
    required this.rides,
    required this.searches,
    required this.devices,
    required this.cachedRoutes,
  });

  int get total => favorites + rides + searches + devices + cachedRoutes;

  @override
  String toString() {
    return 'DatabaseStats(favorites: $favorites, rides: $rides, searches: $searches, devices: $devices, cachedRoutes: $cachedRoutes, total: $total)';
  }
}

// Database connection helper
class DatabaseConnection {
  static AppDatabase? _instance;

  static Future<AppDatabase> get() async {
    if (_instance != null) {
      return _instance!;
    }

    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'nmaxnav.db'));
    _instance = AppDatabase(NativeDatabase.createInBackground(file));
    return _instance!;
  }

  static Future<void> close() async {
    await _instance?.close();
    _instance = null;
  }

  static Future<void> reset() async {
    await close();
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'nmaxnav.db'));
    if (await file.exists()) {
      await file.delete();
    }
    await get();
  }
}