import 'dart:math';
import 'package:flutter/material.dart';

/// Kisan Mitra — Nagali Splash Screen
///
/// A custom-animated splash featuring a traditional Indian nagali (plough)
/// moving across a layered soil scene with animated wheat and a weather cycle.
/// Auto-navigates to [nextRoute] after [autoNavigateAfter] seconds.
class SplashScreen extends StatefulWidget {
  /// The route name to push after animation completes.
  final String nextRoute;

  /// How long to show the splash before auto-navigating (default 5 s).
  final Duration autoNavigateAfter;

  const SplashScreen({
    super.key,
    required this.nextRoute,
    this.autoNavigateAfter = const Duration(seconds: 5),
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();
    _fadeIn = CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);

    // Auto-navigate after the specified duration
    Future.delayed(widget.autoNavigateAfter, _navigate);
  }

  void _navigate() {
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(widget.nextRoute);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _navigate, // tap anywhere to skip
      child: Scaffold(
        backgroundColor: const Color(0xFF1B5E20),
        body: FadeTransition(
          opacity: _fadeIn,
          child: Stack(
            children: [
              // Deep green gradient background
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF1B5E20),
                      Color(0xFF2E7D32),
                      Color(0xFF1A6025),
                    ],
                  ),
                ),
              ),

              // Decorative leaf — top right
              const Positioned(
                top: -20,
                right: -10,
                child: Opacity(
                  opacity: 0.3,
                  child: Icon(Icons.eco, size: 120, color: Color(0xFF4CAF50)),
                ),
              ),

              SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: Column(
                      children: [
                    // ── Top section ──────────────────────────────────
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left: logo + tagline
                            Expanded(
                              flex: 5,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 32),
                                  // Circular logo badge
                                  Container(
                                    width: 130,
                                    height: 130,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: const Color(0xFF2E7D32),
                                      border: Border.all(
                                        color: const Color(0xFFCDA84A),
                                        width: 3,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.3),
                                          blurRadius: 12,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: const Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Kisan Mitra',
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.white,
                                              fontFamily: 'Georgia',
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                          SizedBox(height: 4),
                                          Text(
                                            'కిసాన్ మిత్ర',
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Color(0xFFA5D6A7),
                                              fontWeight: FontWeight.w600,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 32),

                                  const Text(
                                    'Continuous Growth',
                                    style: TextStyle(
                                      fontSize: 22,
                                      color: Color(0xFF8BC34A),
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    'నిరంతర అభివృద్ధి',
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Color(0xFF8BC34A),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Right: weather cycle animation
                            const Expanded(
                              flex: 5,
                              child: Column(
                                children: [
                                  SizedBox(height: 20),
                                  _WeatherCycleWidget(),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ── Ground + Nagali ──────────────────────────────
                    const _GroundScene(),

                    // ── Bottom Nav preview ───────────────────────────
                    _buildBottomNav(),
                  ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(icon: Icons.home_rounded, label: 'Home', active: true),
          _NavItem(icon: Icons.storefront_outlined, label: 'Market'),
          _NavItem(icon: Icons.grass_outlined, label: 'Crops'),
          _NavItem(icon: Icons.person_outline_rounded, label: 'Profile'),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────
//  Nav item (preview — non-functional on splash)
// ──────────────────────────────────────────────────────────────
class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;

  const _NavItem({
    required this.icon,
    required this.label,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: active
              ? const BoxDecoration(
                  color: Color(0xFFCDA84A),
                  shape: BoxShape.circle,
                )
              : null,
          child: Icon(
            icon,
            color: active ? Colors.white : Colors.grey[600],
            size: 24,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: active ? const Color(0xFFCDA84A) : Colors.grey[600],
            fontWeight: active ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

// ──────────────────────────────────────────────────────────────
//  Weather cycle: sun ↔ rain cloud animated arrows
// ──────────────────────────────────────────────────────────────
class _WeatherCycleWidget extends StatefulWidget {
  const _WeatherCycleWidget();

  @override
  State<_WeatherCycleWidget> createState() => _WeatherCycleWidgetState();
}

class _WeatherCycleWidgetState extends State<_WeatherCycleWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _rotate;
  late Animation<double> _sunScale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _rotate = Tween<double>(begin: -0.05, end: 0.05).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
    _sunScale = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => SizedBox(
        width: 160,
        height: 140,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(
              size: const Size(160, 140),
              painter: _ArrowsCyclePainter(),
            ),
            Positioned(
              left: 10,
              top: 30,
              child: Transform.scale(
                scale: _sunScale.value,
                child: const _SunWidget(),
              ),
            ),
            Positioned(
              right: 8,
              top: 18,
              child: Transform.rotate(
                angle: _rotate.value,
                child: const _RainCloudWidget(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArrowsCyclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF8BC34A)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final topPath = Path()
      ..moveTo(55, 40)
      ..quadraticBezierTo(80, 10, 110, 35);
    canvas.drawPath(topPath, paint);
    _drawArrowHead(canvas, const Offset(107, 33), const Offset(115, 42), paint);

    final botPath = Path()
      ..moveTo(110, 75)
      ..quadraticBezierTo(80, 100, 50, 75);
    canvas.drawPath(botPath, paint);
    _drawArrowHead(canvas, const Offset(53, 77), const Offset(44, 68), paint);
  }

  void _drawArrowHead(Canvas canvas, Offset tip, Offset direction, Paint p) {
    final angle = atan2(direction.dy - tip.dy, direction.dx - tip.dx);
    final path = Path()
      ..moveTo(tip.dx, tip.dy)
      ..lineTo(
          tip.dx - 10 * cos(angle - 0.4), tip.dy - 10 * sin(angle - 0.4))
      ..moveTo(tip.dx, tip.dy)
      ..lineTo(
          tip.dx - 10 * cos(angle + 0.4), tip.dy - 10 * sin(angle + 0.4));
    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(_) => false;
}

class _SunWidget extends StatelessWidget {
  const _SunWidget();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFFFFC107),
        boxShadow: [
          BoxShadow(color: Color(0x66FFC107), blurRadius: 10),
        ],
      ),
      child: const Center(
        child: Text('☀️', style: TextStyle(fontSize: 28)),
      ),
    );
  }
}

class _RainCloudWidget extends StatelessWidget {
  const _RainCloudWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 56,
          height: 36,
          decoration: BoxDecoration(
            color: const Color(0xFFB0BEC5),
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(color: Color(0x44546E7A), blurRadius: 8),
            ],
          ),
        ),
        const SizedBox(height: 3),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            4,
            (i) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Container(
                width: 2,
                height: 10 + (i % 2) * 4.0,
                decoration: BoxDecoration(
                  color: const Color(0xFF42A5F5),
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ──────────────────────────────────────────────────────────────
//  Ground scene: layered soil + wheat + animated nagali
// ──────────────────────────────────────────────────────────────
class _GroundScene extends StatelessWidget {
  const _GroundScene();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260,
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _SoilLayersPainter())),
          const Positioned(right: 0, bottom: 80, child: _WheatField()),
          const Positioned.fill(child: _AnimatedNagali()),
        ],
      ),
    );
  }
}

class _SoilLayersPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final p1 = Paint()..color = const Color(0xFFCD853F);
    final path1 = Path()
      ..moveTo(0, h * 0.30)
      ..quadraticBezierTo(w * 0.3, h * 0.24, w * 0.6, h * 0.30)
      ..quadraticBezierTo(w * 0.8, h * 0.35, w, h * 0.28)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(path1, p1);

    final p2 = Paint()..color = const Color(0xFFAD6820);
    final path2 = Path()
      ..moveTo(0, h * 0.50)
      ..quadraticBezierTo(w * 0.4, h * 0.44, w * 0.7, h * 0.52)
      ..quadraticBezierTo(w * 0.85, h * 0.56, w, h * 0.50)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(path2, p2);

    final p3 = Paint()..color = const Color(0xFF7B4A10);
    final path3 = Path()
      ..moveTo(0, h * 0.70)
      ..quadraticBezierTo(w * 0.5, h * 0.65, w, h * 0.72)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(path3, p3);
  }

  @override
  bool shouldRepaint(_) => false;
}

// ──────────────────────────────────────────────────────────────
//  Wheat field
// ──────────────────────────────────────────────────────────────
class _WheatField extends StatefulWidget {
  const _WheatField();

  @override
  State<_WheatField> createState() => _WheatFieldState();
}

class _WheatFieldState extends State<_WheatField>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _sway;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat(reverse: true);
    _sway = Tween<double>(begin: -0.04, end: 0.04).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _sway,
      builder: (_, __) => CustomPaint(
        size: const Size(180, 170),
        painter: _WheatPainter(sway: _sway.value),
      ),
    );
  }
}

class _WheatPainter extends CustomPainter {
  final double sway;
  const _WheatPainter({required this.sway});

  @override
  void paint(Canvas canvas, Size size) {
    final stemPaint = Paint()
      ..color = const Color(0xFF4CAF50)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final leafPaint = Paint()
      ..color = const Color(0xFF66BB6A)
      ..style = PaintingStyle.fill;

    final headPaint = Paint()
      ..color = const Color(0xFF8BC34A)
      ..style = PaintingStyle.fill;

    final stalks = [
      {'x': 20.0, 'h': 140.0, 'offset': 0.0},
      {'x': 45.0, 'h': 155.0, 'offset': 0.01},
      {'x': 70.0, 'h': 148.0, 'offset': -0.01},
      {'x': 95.0, 'h': 160.0, 'offset': 0.02},
      {'x': 120.0, 'h': 145.0, 'offset': -0.02},
      {'x': 148.0, 'h': 152.0, 'offset': 0.01},
    ];

    for (final s in stalks) {
      final x = s['x'] as double;
      final h = s['h'] as double;
      final off = s['offset'] as double;
      final topSway = sway + off;
      final baseY = size.height;
      final tipX = x + topSway * h * 4;
      final tipY = baseY - h;

      final stemPath = Path()
        ..moveTo(x, baseY)
        ..quadraticBezierTo(
            x + topSway * h * 2, baseY - h * 0.5, tipX, tipY);
      canvas.drawPath(stemPath, stemPaint);

      _drawLeaf(canvas, x, baseY - h * 0.4, tipX, tipY, topSway, leafPaint, true);
      _drawLeaf(canvas, x, baseY - h * 0.65, tipX, tipY, topSway, leafPaint, false);
      _drawWheatHead(canvas, tipX, tipY, headPaint);
      _drawScatterGrains(canvas, tipX, tipY);
    }
  }

  void _drawLeaf(Canvas canvas, double baseX, double baseY, double tipX,
      double tipY, double sway, Paint paint, bool left) {
    final dir = left ? -1.0 : 1.0;
    final lx = baseX + sway * 30;
    final path = Path()
      ..moveTo(lx, baseY)
      ..quadraticBezierTo(lx + dir * 22, baseY - 14, lx + dir * 18, baseY - 28)
      ..quadraticBezierTo(lx + dir * 6, baseY - 16, lx, baseY)
      ..close();
    canvas.drawPath(path, paint);
  }

  void _drawWheatHead(Canvas canvas, double cx, double cy, Paint paint) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx, cy - 12), width: 6, height: 24),
        const Radius.circular(3),
      ),
      paint,
    );
    for (int i = 0; i < 5; i++) {
      final y = cy - 4 - i * 4.5;
      canvas.drawOval(
        Rect.fromCenter(center: Offset(cx - 7, y), width: 10, height: 5),
        paint..color = const Color(0xFF8BC34A),
      );
      canvas.drawOval(
        Rect.fromCenter(center: Offset(cx + 7, y), width: 10, height: 5),
        paint..color = const Color(0xFFA5D64A),
      );
    }
  }

  void _drawScatterGrains(Canvas canvas, double cx, double cy) {
    final grainPaint = Paint()
      ..color = const Color(0xFFFFC107).withOpacity(0.7);
    final rnd = Random(cx.toInt());
    for (int i = 0; i < 3; i++) {
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(
            cx + rnd.nextDouble() * 30 - 10,
            cy + rnd.nextDouble() * 20 - 5,
          ),
          width: 5,
          height: 3,
        ),
        grainPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_WheatPainter old) => old.sway != sway;
}

// ──────────────────────────────────────────────────────────────
//  Animated Nagali — moves laterally across the soil scene
// ──────────────────────────────────────────────────────────────
class _AnimatedNagali extends StatefulWidget {
  const _AnimatedNagali();

  @override
  State<_AnimatedNagali> createState() => _AnimatedNagaliState();
}

class _AnimatedNagaliState extends State<_AnimatedNagali>
    with TickerProviderStateMixin {
  late AnimationController _moveCtrl;
  late AnimationController _soilCtrl;
  late Animation<double> _posX;
  late Animation<double> _bob;
  late Animation<double> _soilT;

  @override
  void initState() {
    super.initState();
    _moveCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    )..repeat(reverse: true);

    _soilCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..repeat();

    _posX = CurvedAnimation(parent: _moveCtrl, curve: Curves.easeInOut);
    _bob = Tween<double>(begin: -3.0, end: 3.0).animate(
      CurvedAnimation(parent: _moveCtrl, curve: Curves.easeInOut),
    );
    _soilT = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _soilCtrl, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _moveCtrl.dispose();
    _soilCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final w = constraints.maxWidth;
      final h = constraints.maxHeight;

      return AnimatedBuilder(
        animation: Listenable.merge([_moveCtrl, _soilCtrl]),
        builder: (_, __) {
          final nagaliX = w * 0.55 - _posX.value * (w * 0.40);
          final nagaliY = h * 0.28 + _bob.value;
          final goingLeft = _posX.value > 0.5;

          return CustomPaint(
            painter: _NagaliScenePainter(
              nagaliX: nagaliX,
              nagaliY: nagaliY,
              soilT: _soilT.value,
              furrowT: _posX.value,
              goingLeft: goingLeft,
              sceneW: w,
              sceneH: h,
            ),
          );
        },
      );
    });
  }
}

class _NagaliScenePainter extends CustomPainter {
  final double nagaliX;
  final double nagaliY;
  final double soilT;
  final double furrowT;
  final bool goingLeft;
  final double sceneW;
  final double sceneH;

  const _NagaliScenePainter({
    required this.nagaliX,
    required this.nagaliY,
    required this.soilT,
    required this.furrowT,
    required this.goingLeft,
    required this.sceneW,
    required this.sceneH,
  });

  @override
  void paint(Canvas canvas, Size size) {
    _drawFurrow(canvas, size);
    _drawSoilParticles(canvas);
    _drawNagali(canvas);
  }

  void _drawFurrow(Canvas canvas, Size size) {
    final y = nagaliY + 52;
    final furrowPaint = Paint()
      ..color = const Color(0xFF5C3010).withOpacity(0.75)
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    final startX = sceneW * 0.05;
    final endX = nagaliX - 10;
    if (endX > startX) {
      canvas.drawLine(Offset(startX, y), Offset(endX, y), furrowPaint);
    }

    final shadowPaint = Paint()
      ..color = const Color(0xFF3B1F08).withOpacity(0.5)
      ..strokeWidth = 2.5;
    if (endX > startX + 4) {
      canvas.drawLine(
          Offset(startX + 2, y + 2), Offset(endX - 2, y + 2), shadowPaint);
    }
  }

  void _drawSoilParticles(Canvas canvas) {
    if (soilT < 0.05) return;
    final bladeX = nagaliX - 20;
    final bladeY = nagaliY + 50;

    const particles = [
      _Particle(-24, -26, 5.0, 0.00),
      _Particle(-12, -34, 4.0, 0.08),
      _Particle(-32, -14, 3.5, 0.04),
      _Particle(6, -22, 3.0, 0.12),
      _Particle(-18, -8, 2.5, 0.16),
      _Particle(-28, -20, 4.5, 0.06),
    ];

    for (final p in particles) {
      final t = (soilT - p.delay).clamp(0.0, 1.0);
      if (t <= 0) continue;
      final opacity = (1.0 - t) * 0.9;
      final cx = bladeX + p.dx * t;
      final cy = bladeY + p.dy * t;
      final r = p.r * (1.0 - t * 0.4);
      canvas.drawCircle(
        Offset(cx, cy),
        r,
        Paint()..color = const Color(0xFF8B5E3C).withOpacity(opacity),
      );
    }
  }

  void _drawNagali(Canvas canvas) {
    canvas.save();
    canvas.translate(nagaliX, nagaliY);
    if (goingLeft) canvas.scale(-1.0, 1.0);
    _paintNagali(canvas);
    canvas.restore();
  }

  void _paintNagali(Canvas canvas) {
    final woodBase = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFF8B3A10),
          Color(0xFFBF6020),
          Color(0xFFD4843A),
          Color(0xFFA04820)
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(const Rect.fromLTWH(-20, -120, 160, 180));

    final woodEdge = Paint()
      ..color = const Color(0xFF6B2A08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final metalPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF9AABB8), Color(0xFF6B7B8D), Color(0xFF4A5568)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(const Rect.fromLTWH(-30, 30, 60, 60));

    final metalEdge = Paint()
      ..color = const Color(0xFF37474F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    // 1. Long diagonal handle
    final handlePath = Path()
      ..moveTo(-8, -110)
      ..lineTo(100, -10)
      ..lineTo(95, 4)
      ..lineTo(-14, -100)
      ..close();
    canvas.drawPath(handlePath, woodBase);
    canvas.drawPath(handlePath, woodEdge);

    // Grain texture
    final grainPaint = Paint()
      ..color = const Color(0xFF7B2E08).withOpacity(0.35)
      ..strokeWidth = 1.0;
    for (int i = 0; i < 6; i++) {
      final t = i / 6.0;
      canvas.drawLine(
        Offset(-8 + t * 108, -110 + t * 100),
        Offset(-8 + t * 108 + 6, -110 + t * 100 + 8),
        grainPaint,
      );
    }

    // 2. Vertical shank
    final shankPath = Path()
      ..moveTo(-10, -8)
      ..lineTo(10, -8)
      ..lineTo(12, 48)
      ..lineTo(-12, 48)
      ..close();
    canvas.drawPath(shankPath, woodBase);
    canvas.drawPath(shankPath, woodEdge);

    // Binding at junction
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          const Rect.fromLTWH(-16, -12, 32, 12), const Radius.circular(3)),
      Paint()..color = const Color(0xFF5C2A08),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          const Rect.fromLTWH(-16, -12, 32, 12), const Radius.circular(3)),
      Paint()
        ..color = const Color(0xFF546E7A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // Bolt
    canvas.drawCircle(Offset.zero, 5, Paint()..color = const Color(0xFF78909C));
    canvas.drawCircle(Offset.zero, 3, Paint()..color = const Color(0xFF9AABB8));

    // 3. Curved mould-board
    final mouldPath = Path()
      ..moveTo(-12, 42)
      ..quadraticBezierTo(-20, 55, -32, 62)
      ..quadraticBezierTo(-44, 68, -38, 78)
      ..lineTo(-22, 72)
      ..quadraticBezierTo(-16, 65, -8, 56)
      ..quadraticBezierTo(4, 44, 12, 42)
      ..close();
    canvas.drawPath(mouldPath, woodBase);
    canvas.drawPath(mouldPath, woodEdge);

    // 4. Iron blade
    final bladePath = Path()
      ..moveTo(-38, 75)
      ..lineTo(-62, 80)
      ..lineTo(-55, 92)
      ..lineTo(-24, 86)
      ..quadraticBezierTo(-16, 82, -20, 74)
      ..close();
    canvas.drawPath(
      bladePath.shift(const Offset(2, 3)),
      Paint()..color = Colors.black.withOpacity(0.25),
    );
    canvas.drawPath(bladePath, metalPaint);
    canvas.drawPath(bladePath, metalEdge);

    // Blade highlight
    canvas.drawLine(
      const Offset(-62, 80),
      const Offset(-55, 90),
      Paint()
        ..color = Colors.white.withOpacity(0.5)
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.round,
    );

    // Blade rivet
    canvas.drawCircle(
      const Offset(-32, 80),
      3.5,
      Paint()..color = const Color(0xFF78909C),
    );

    // 5. Upper handle grip
    final gripPath = Path()
      ..moveTo(-14, -102)
      ..lineTo(-6, -112)
      ..quadraticBezierTo(2, -120, 10, -118)
      ..lineTo(6, -106)
      ..quadraticBezierTo(-2, -108, -8, -100)
      ..close();
    canvas.drawPath(gripPath, woodBase);
    canvas.drawPath(gripPath, woodEdge);

    final bandPaint = Paint()
      ..color = const Color(0xFF5C2A08)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    for (int i = 0; i < 3; i++) {
      final t = i / 3.0;
      canvas.drawLine(
        Offset(-10 + t * 14, -108 + t * 8),
        Offset(-10 + t * 14 + 4, -108 + t * 8 + 6),
        bandPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_NagaliScenePainter old) =>
      old.nagaliX != nagaliX ||
      old.nagaliY != nagaliY ||
      old.soilT != soilT ||
      old.furrowT != furrowT;
}

class _Particle {
  final double dx, dy, r, delay;
  const _Particle(this.dx, this.dy, this.r, this.delay);
}
