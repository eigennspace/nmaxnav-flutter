import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:nmaxnav_flutter/core/config/app_config.dart';
import 'package:nmaxnav_flutter/core/theme/app_theme.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/features/initialization/presentation/pages/initialization_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables
  await dotenv.load(fileName: "config/.env.development");

  // Initialize app configuration
  final appConfig = AppConfig.fromEnvironment();

  // Initialize logger
  AppLogger.initialize(
    level: appConfig.logLevel.toLogLevel(),
    isProduction: appConfig.isProduction,
  );

  // Log app startup
  AppLogger.i('Starting NMax Navigator in ${appConfig.environment.name} mode');

  runApp(
    ProviderScope(
      child: NMaxNavigatorApp(
        appConfig: appConfig,
      ),
    ),
  );
}

class NMaxNavigatorApp extends ConsumerWidget {
  final AppConfig appConfig;

  const NMaxNavigatorApp({
    super.key,
    required this.appConfig,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'NMax Navigator',
      debugShowCheckedModeBanner: appConfig.isDevelopment,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      home: const InitializationPage(),
    );
  }
}
