import 'dart:async';
import 'dart:math';

import 'package:einfarht/core/routes/routes_names.dart';
import 'package:einfarht/core/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      context.go(RoutesNames.onboardOne);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset('assets/svgs/Logo.svg'),
            const SizedBox(
              height: 65,
            ),
            const Center(child: InfinityLoader()),
          ],
        ),
      ),
    );
  }
}

class InfinityLoader extends StatefulWidget {
  const InfinityLoader({super.key});

  @override
  State<InfinityLoader> createState() => _InfinityLoaderState();
}

class _InfinityLoaderState extends State<InfinityLoader>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: const Size(80, 40),
        painter: _InfinityPainter(_c),
      );
}

class _InfinityPainter extends CustomPainter {
  _InfinityPainter(this.progress) : super(repaint: progress);
  final Animation<double> progress;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    for (var i = 0; i <= 200; i++) {
      final t = i / 200 * 2 * pi;
      final x = size.width / 2 * (1 + cos(t));
      final y = size.height / 2 * (1 + sin(2 * t));
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }

    final metric = path.computeMetrics().first;
    final len = metric.length;
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    void segment(double offset, double fraction) {
      final start = ((progress.value + offset) % 1) * len;
      final end = start + fraction * len;
      final piece = metric.extractPath(start, min(end, len));
      if (end > len) {
        piece.extendWithPath(metric.extractPath(0, end - len), Offset.zero);
      }
      canvas.drawPath(piece, paint);
    }

    segment(0, 0.40); // long piece
    segment(0.62, 0.15); // short piece
  }

  @override
  bool shouldRepaint(_InfinityPainter old) => false;
}
