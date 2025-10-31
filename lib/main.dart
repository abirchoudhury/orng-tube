import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';

import 'core/di/service_locator.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    // Initialize dependency injection
    await setupServiceLocator();
    
    runApp(
      const ProviderScope(
        child: YouTubeCloneApp(),
      ),
    );
  } catch (e) {
    // Fallback app if service locator fails
    runApp(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text('Failed to initialize app: $e'),
          ),
        ),
      ),
    );
  }
}

class YouTubeCloneApp extends ConsumerWidget {
  const YouTubeCloneApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appRouter = GetIt.instance<AppRouter>();
    
    return MaterialApp.router(
      title: 'YouTube Clone',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: appRouter.config(),
      debugShowCheckedModeBanner: false,
    );
  }
}
