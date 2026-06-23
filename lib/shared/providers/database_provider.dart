import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nmaxnav_flutter/core/database/app_database.dart';

/// Provider for the AppDatabase instance
final appDatabaseProvider = FutureProvider<AppDatabase>((ref) async {
  final db = await DatabaseConnection.get();
  return db;
});
