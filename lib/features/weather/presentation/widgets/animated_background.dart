import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../core/utils/weather_helper.dart';

class AnimatedBackground extends StatefulWidget {
  const AnimatedBackground({
    super.key,
    required this.weatherCode,
    required this.isDay,
    required this.child,
  });

  final int weatherCode;
  final bool isDay;
  final Widget child;

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  late AnimationController _bgController;
  late AnimationController _particleController;

  @override
  void initState() {
    super.initState();
    _bgController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _particleController = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    )..repeat();
  }

  @override
  void didUpdateWidget(AnimatedBackground oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.weatherCode != widget.weatherCode ||
        oldWidget.isDay != widget.isDay) {
      _bgController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _bgController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  bool get _isRainy =>
      widget.weatherCode >= 200 && widget.weatherCode < 600;

  bool get _isCloudy =>
      widget.weatherCode >= 801 && widget.weatherCode <= 804;

  bool get _isClear => widget.weatherCode == 800;

  bool get _isSnowy =>
      widget.weatherCode >= 600 && widget.weatherCode < 700;

  @override
  Widget build(BuildContext context) {
    final gradient = WeatherHelper.getGradient(
      widget.weatherCode,
      widget.isDay,
    );

    return Stack(
      children: [
        // ✅ Animated gradient background
        AnimatedContainer(
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradient,
            ),
          ),
        ),

        // ✅ Stars for clear night
        if (_isClear && !widget.isDay)
          const Positioned.fill(
            child: CustomPaint(
              painter: _StarsBackgroundPainter(),
            ),
          ),

        // ✅ Rain particles
        if (_isRainy)
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _particleController,
              builder: (context, _) => CustomPaint(
                painter: _RainPainter(_particleController.value),
              ),
            ),
          ),

        // ✅ Snow particles
        if (_isSnowy)
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _particleController,
              builder: (context, _) => CustomPaint(
                painter: _SnowPainter(_particleController.value),
              ),
            ),
          ),

        // ✅ Cloud overlay for cloudy weather
        if (_isCloudy)
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _particleController,
              builder: (context, _) => CustomPaint(
                painter: _CloudOverlayPainter(_particleController.value),
              ),
            ),
          ),

        // ✅ Subtle sun glow for clear day
        if (_isClear && widget.isDay)
          Positioned(
            top: -60,
            right: -60,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.yellow.withOpacity(0.25),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

        // ✅ Main child content
        widget.child,
      ],
    );
  }
}

// ✅ Stars painter
class _StarsBackgroundPainter extends CustomPainter {
  const _StarsBackgroundPainter();

  static const List<Offset> _stars = [
    Offset(0.05, 0.08), Offset(0.12, 0.22), Offset(0.25, 0.05),
    Offset(0.38, 0.18), Offset(0.50, 0.03), Offset(0.63, 0.14),
    Offset(0.75, 0.07), Offset(0.88, 0.20), Offset(0.92, 0.09),
    Offset(0.07, 0.35), Offset(0.18, 0.48), Offset(0.33, 0.42),
    Offset(0.45, 0.55), Offset(0.60, 0.38), Offset(0.72, 0.52),
    Offset(0.83, 0.44), Offset(0.95, 0.60), Offset(0.10, 0.65),
    Offset(0.22, 0.78), Offset(0.35, 0.70), Offset(0.48, 0.82),
    Offset(0.62, 0.72), Offset(0.77, 0.88), Offset(0.89, 0.75),
    Offset(0.03, 0.90), Offset(0.15, 0.93), Offset(0.55, 0.96),
    Offset(0.68, 0.85), Offset(0.80, 0.92), Offset(0.97, 0.85),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.6)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < _stars.length; i++) {
      final star = _stars[i];
      final radius = i % 3 == 0 ? 2.0 : 1.2;
      canvas.drawCircle(
        Offset(star.dx * size.width, star.dy * size.height),
        radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _StarsBackgroundPainter oldDelegate) => false;
}

// ✅ Rain painter
class _RainPainter extends CustomPainter {
  final double progress;
  static final Random _random = Random(42);
  static final List<Offset> _drops = List.generate(
    60,
    (_) => Offset(_random.nextDouble(), _random.nextDouble()),
  );

  _RainPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.lightBlue.withOpacity(0.35)
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;

    for (final drop in _drops) {
      final x = drop.dx * size.width;
      final y = ((drop.dy + progress) % 1.0) * size.height;
      canvas.drawLine(
        Offset(x, y),
        Offset(x - 2, y + 14),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_RainPainter old) => old.progress != progress;
}

// ✅ Snow painter
class _SnowPainter extends CustomPainter {
  final double progress;
  static final Random _random = Random(99);
  static final List<Offset> _flakes = List.generate(
    40,
    (_) => Offset(_random.nextDouble(), _random.nextDouble()),
  );

  _SnowPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.7)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < _flakes.length; i++) {
      final flake = _flakes[i];
      final x = (flake.dx + sin(progress * 2 * pi + i) * 0.02) * size.width;
      final y = ((flake.dy + progress * 0.4) % 1.0) * size.height;
      canvas.drawCircle(Offset(x, y), i % 3 == 0 ? 3.5 : 2.0, paint);
    }
  }

  @override
  bool shouldRepaint(_SnowPainter old) => old.progress != progress;
}

// ✅ Cloud overlay painter
class _CloudOverlayPainter extends CustomPainter {
  final double progress;

  _CloudOverlayPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.06)
      ..style = PaintingStyle.fill;

    final offset = progress * size.width * 0.15;

    for (int i = 0; i < 3; i++) {
      final cx = size.width * (0.2 + i * 0.3) + offset * (i.isEven ? 1 : -1);
      final cy = size.height * (0.08 + i * 0.05);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(cx, cy),
          width: size.width * 0.45,
          height: size.height * 0.08,
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_CloudOverlayPainter old) => old.progress != progress;
}