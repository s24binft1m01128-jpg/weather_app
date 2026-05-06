import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:go_router/go_router.dart';
import 'core/theme/app_theme.dart';
import 'features/weather/presentation/bloc/search_bloc.dart';
import 'features/weather/presentation/bloc/theme_cubit.dart';
import 'features/weather/presentation/bloc/weather_bloc.dart';
import 'features/weather/presentation/pages/detail_page.dart';
import 'features/weather/presentation/pages/forecast_page.dart';
import 'features/weather/presentation/pages/home_page.dart';
import 'features/weather/presentation/pages/hourly_page.dart';
import 'features/weather/presentation/pages/search_page.dart';
import 'features/weather/presentation/pages/settings_page.dart';
import 'features/weather/presentation/pages/splash_page.dart';
import 'injection/injection_container.dart' as di;

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: '/splash',
      debugLogDiagnostics: false,
      routes: [
        GoRoute(
          path: '/splash',
          name: 'splash',
          builder: (context, state) => const SplashPage(),
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const SplashPage(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 500),
          ),
        ),
        GoRoute(
          path: '/home',
          name: 'home',
          builder: (context, state) => const HomePage(),
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const HomePage(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return SlideTransition(
                position: animation.drive(
                  Tween(begin: const Offset(1, 0), end: Offset.zero),
                ),
                child: child,
              );
            },
            transitionDuration: const Duration(milliseconds: 400),
          ),
        ),
        GoRoute(
          path: '/search',
          name: 'search',
          builder: (context, state) => const SearchPage(),
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const SearchPage(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return SlideTransition(
                position: animation.drive(
                  Tween(begin: const Offset(0, 1), end: Offset.zero),
                ),
                child: child,
              );
            },
            transitionDuration: const Duration(milliseconds: 400),
          ),
        ),
        GoRoute(
          path: '/settings',
          name: 'settings',
          builder: (context, state) => const SettingsPage(),
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const SettingsPage(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return SlideTransition(
                position: animation.drive(
                  Tween(begin: const Offset(1, 0), end: Offset.zero),
                ),
                child: child,
              );
            },
            transitionDuration: const Duration(milliseconds: 400),
          ),
        ),
        GoRoute(
          path: '/hourly',
          name: 'hourly',
          builder: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;
            final hourlyData = extra?['hourlyData'] ?? [];
            final isCelsius = extra?['isCelsius'] ?? true;
            return HourlyPage(hourlyData: hourlyData, isCelsius: isCelsius);
          },
          pageBuilder: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;
            final hourlyData = extra?['hourlyData'] ?? [];
            final isCelsius = extra?['isCelsius'] ?? true;
            return CustomTransitionPage(
              key: state.pageKey,
              child: HourlyPage(hourlyData: hourlyData, isCelsius: isCelsius),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                return SlideTransition(
                  position: animation.drive(
                    Tween(begin: const Offset(0, 1), end: Offset.zero),
                  ),
                  child: child,
                );
              },
              transitionDuration: const Duration(milliseconds: 400),
            );
          },
        ),
        GoRoute(
          path: '/forecast',
          name: 'forecast',
          builder: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;
            final forecast = extra?['forecast'];
            final isCelsius = extra?['isCelsius'] ?? true;
            return ForecastPage(forecast: forecast, isCelsius: isCelsius);
          },
          pageBuilder: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;
            final forecast = extra?['forecast'];
            final isCelsius = extra?['isCelsius'] ?? true;
            return CustomTransitionPage(
              key: state.pageKey,
              child: ForecastPage(forecast: forecast, isCelsius: isCelsius),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                return SlideTransition(
                  position: animation.drive(
                    Tween(begin: const Offset(1, 0), end: Offset.zero),
                  ),
                  child: child,
                );
              },
              transitionDuration: const Duration(milliseconds: 400),
            );
          },
        ),
        GoRoute(
          path: '/details',
          name: 'details',
          builder: (context, state) => const DetailPage(),
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const DetailPage(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 300),
          ),
        ),
        GoRoute(
          path: '/detail/:cityId',
          name: 'detail',
          builder: (context, state) => const DetailPage(),
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const DetailPage(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return SlideTransition(
                position: animation.drive(
                  Tween(begin: const Offset(1, 0), end: Offset.zero),
                ),
                child: child,
              );
            },
            transitionDuration: const Duration(milliseconds: 400),
          ),
        ),
      ],
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider<WeatherBloc>(create: (_) => di.sl<WeatherBloc>()),
        BlocProvider<SearchBloc>(create: (_) => di.sl<SearchBloc>()),
        BlocProvider<ThemeCubit>(create: (_) => di.sl<ThemeCubit>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp.router(
            title: 'WeatherWave',
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: themeMode,
            routerConfig: router,
            debugShowCheckedModeBanner: false,
            // REMOVED: usePathUrlStrategy: true  ← not a valid parameter
          );
        },
      ),
    );
  }
}
