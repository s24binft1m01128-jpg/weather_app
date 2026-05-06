import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:weather_app/core/theme/app_theme.dart';

import '../bloc/weather_bloc.dart';
import '../bloc/weather_event.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Initialize app after frame is rendered (critical for web DWDS)
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _initializeApp();
    });
  }

  Future<void> _initializeApp() async {
    try {
      // Load weather data
      if (mounted) {
        context.read<WeatherBloc>().add(const LoadWeatherByLocation());
      }

      // Wait for splash animation to complete
      await Future.delayed(const Duration(seconds: 2, milliseconds: 500));

      // Navigate to home WITHOUT context (web safe)
      if (mounted) {
        context.go('/home');
      }
    } catch (e) {
      debugPrint('Splash initialization error: $e');
      if (mounted) {
        context.go('/home');
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppTheme.bgDark : AppTheme.bgLight,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
                    AppTheme.bgDark,
                    AppTheme.surfaceDark.withOpacity(0.8),
                  ]
                : [
                    AppTheme.bgLight,
                    AppTheme.surfaceLight.withOpacity(0.8),
                  ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animated logo with fade + scale
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppTheme.primaryLight.withOpacity(0.8),
                      AppTheme.secondaryLight.withOpacity(0.6),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryLight.withOpacity(0.3),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Center(
                  child: Lottie.asset(
                    'assets/animations/splash.json',
                    width: 100,
                    height: 100,
                    repeat: true,
                    errorBuilder: (context, error, stackTrace) {
                      return Text(
                        '🌤️',
                        style: Theme.of(context).textTheme.displayLarge,
                      );
                    },
                  ),
                ),
              ).animate().fadeIn(duration: 600.ms, curve: Curves.easeOut).scale(
                    begin: const Offset(0.5, 0.5),
                    end: const Offset(1, 1),
                    duration: 600.ms,
                    curve: Curves.elasticOut,
                  ),

              const SizedBox(height: 48),

              // App name with letter-by-letter animation
              Text(
                'WeatherWave',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
              ).animate().fadeIn(delay: 300.ms, duration: 600.ms).slideY(
                    begin: 0.3,
                    end: 0,
                    duration: 600.ms,
                    curve: Curves.easeOut,
                  ),

              const SizedBox(height: 16),

              // Tagline
              Text(
                'Your Weather Companion',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isDark
                          ? Colors.white.withOpacity(0.7)
                          : Colors.black.withOpacity(0.6),
                    ),
              ).animate().fadeIn(delay: 500.ms, duration: 600.ms).slideY(
                    begin: 0.2,
                    end: 0,
                    duration: 600.ms,
                    curve: Curves.easeOut,
                  ),

              const SizedBox(height: 64),

              // Loading indicator
              SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    isDark ? AppTheme.primaryDark : AppTheme.primaryLight,
                  ),
                ),
              ).animate().fadeIn(delay: 700.ms, duration: 600.ms),
            ],
          ),
        ),
      ),
    );
  }
}
