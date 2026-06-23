import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nmaxnav_flutter/core/network/dio_client.dart';
import 'package:nmaxnav_flutter/shared/providers/config_provider.dart';

/// Provider for DioClient
final dioClientProvider = Provider<DioClient>((ref) {
  final config = ref.watch(appConfigProvider);
  return DioClient(config: config);
});
