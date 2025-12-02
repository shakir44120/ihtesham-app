import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'sign_in_screen.dart';

class SplashScreen extends StatefulWidget {
  final Duration duration;

  const SplashScreen({super.key, this.duration = const Duration(seconds: 3)});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _timer = Timer(widget.duration, () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const SignInScreen()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const double loaderSize = 120;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const FlutterLogo(size: 84),
              const SizedBox(height: 24),
              Text(
                'Sign to Text',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: loaderSize,
                height: loaderSize,
                child: CustomPaint(
                  painter: _DotCirclePainter(animation: _controller),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Loading...'),
            ],
          ),
        ),
      ),
    );
  }
}

class _DotCirclePainter extends CustomPainter {
  final Animation<double> animation;

  _DotCirclePainter({required this.animation}) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    const dots = 8;
    final double maxDotRadius = size.width * 0.06;
    final double radius = size.width * 0.33;
    final center = Offset(size.width / 2, size.height / 2);
    final double t = animation.value;

    for (var i = 0; i < dots; i++) {
      final double angle = (2 * math.pi * i) / dots;
      final dx = center.dx + radius * math.cos(angle);
      final dy = center.dy + radius * math.sin(angle);

      final phase = ((i / dots) - t) % 1.0;
      final scaled = 0.4 + 0.6 * (1.0 - _easeInOut(_wrapPhase(phase)));
      final dotRadius = maxDotRadius * scaled;

      paint.color = Colors.blue.withOpacity(0.45 + 0.55 * (scaled - 0.4) / 0.6);
      canvas.drawCircle(Offset(dx, dy), dotRadius, paint);
    }
  }

  double _wrapPhase(double value) {
    var v = value;
    while (v < 0) {
      v += 1;
    }
    while (v > 1) {
      v -= 1;
    }
    return v;
  }

  double _easeInOut(double x) {
    return x < 0.5 ? 2 * x * x : -1 + (4 - 2 * x) * x;
  }

  @override
  bool shouldRepaint(covariant _DotCirclePainter oldDelegate) {
    return oldDelegate.animation != animation;
  }
}
