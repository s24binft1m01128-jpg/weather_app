import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'app.dart';
import 'injection/injection_container.dart' as di;

// Import dart:io only for non-web platforms
import 'dart:io' show exit;

void main() {
  // Wrap entire app initialization to prevent DWDS WipError -32000
  // and handle async errors on web platform
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();

    try {
      // Initialize Hive for local caching
      await Hive.initFlutter();

      // Load environment variables on mobile/desktop only
      // On web, use compile-time constants passed via --dart-define
      if (!kIsWeb) {
        await dotenv.load(fileName: '.env').catchError((_) {
          debugPrint('Warning: .env file not found, using defaults.');
        });
      }

      // Initialize dependency injection
      await di.init();

      // Run app AFTER all initialization is complete
      // Never perform navigation before runApp completes
      runApp(const MyApp());
    } catch (error, stackTrace) {
      debugPrint('Initialization error: $error');
      debugPrintStack(stackTrace: stackTrace);
      // Fallback app if initialization fails
      runApp(const _ErrorApp());
    }
  }, (error, stack) {
    // Catch uncaught async errors (especially important on web)
    debugPrint('Uncaught zone error: $error');
    debugPrintStack(stackTrace: stack);
  });
}

/// Fallback error screen if app initialization fails
class _ErrorApp extends StatelessWidget {
  const _ErrorApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              const Text(
                'App Initialization Error',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Please check your .env file and dependencies',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              if (!kIsWeb)
                ElevatedButton.icon(
                  onPressed: () => exit(0),
                  icon: const Icon(Icons.exit_to_app),
                  label: const Text('Exit'),
                )
              else
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.close),
                  label: const Text('Retry'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
