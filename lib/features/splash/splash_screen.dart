import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:ink_and_wire/core/theme/app_colors.dart';
import 'package:ink_and_wire/features/auth/auth_gate.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _primaryController;
  late AnimationController _glitchController;
  late AnimationController _scanlineController;
  late AnimationController _textController;
  late AnimationController _circuitController;

  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoOpacityAnimation;
  late Animation<double> _glowAnimation;
  late Animation<double> _scanlineAnimation;

  String _displayText = '';
  final String _fullText = 'INK & WIRE';
  int _textIndex = 0;
  Timer? _typingTimer;

  @override
  void initState() {
    super.initState();

    // Primary animation controller
    _primaryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    // Glitch effect controller
    _glitchController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );

    // Scanline animation
    _scanlineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();

    // Text animation controller
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    // Circuit animation
    _circuitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();

    // Logo animations
    _logoScaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _primaryController,
      curve: const Interval(0.0, 0.6, curve: Curves.elasticOut),
    ));

    _logoOpacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _primaryController,
      curve: const Interval(0.0, 0.4, curve: Curves.easeIn),
    ));

    _glowAnimation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _primaryController,
      curve: Curves.easeInOut,
    ));

    _scanlineAnimation = Tween<double>(
      begin: -1.0,
      end: 1.0,
    ).animate(_scanlineController);

    // Start animations
    _primaryController.forward();

    // Typing effect for text
    Future.delayed(const Duration(milliseconds: 600), () {
      _startTypingEffect();
    });

    // Random glitch effect
    _scheduleGlitch();

    // Navigate after delay
    Timer(const Duration(seconds: 4), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const AuthGate(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 500),
        ),
      );
    });
  }

  void _startTypingEffect() {
    _typingTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (_textIndex < _fullText.length) {
        setState(() {
          _displayText += _fullText[_textIndex];
          _textIndex++;
        });
      } else {
        timer.cancel();
        _textController.forward();
      }
    });
  }

  void _scheduleGlitch() {
    Future.delayed(Duration(milliseconds: 800 + math.Random().nextInt(1200)),
        () {
      if (mounted) {
        _glitchController.forward().then((_) {
          _glitchController.reset();
          _scheduleGlitch();
        });
      }
    });
  }

  @override
  void dispose() {
    _primaryController.dispose();
    _glitchController.dispose();
    _scanlineController.dispose();
    _textController.dispose();
    _circuitController.dispose();
    _typingTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0a0e12),
      body: Stack(
        children: [
          // Animated circuit board background
          AnimatedBuilder(
            animation: _circuitController,
            builder: (context, child) {
              return CustomPaint(
                painter: CircuitBoardPainter(
                  animation: _circuitController.value,
                  color: AppColors.neonGreen,
                ),
                size: Size.infinite,
              );
            },
          ),

          // Scanline effect
          AnimatedBuilder(
            animation: _scanlineAnimation,
            builder: (context, child) {
              return Positioned(
                top: MediaQuery.of(context).size.height *
                    (_scanlineAnimation.value + 1) /
                    2,
                left: 0,
                right: 0,
                child: Container(
                  height: 3,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        AppColors.neonGreen.withOpacity(0.3),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              );
            },
          ),

          // Main content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Animated logo with glow
                AnimatedBuilder(
                  animation: Listenable.merge([
                    _primaryController,
                    _glitchController,
                    _glowAnimation,
                  ]),
                  builder: (context, child) {
                    final glitchOffset = _glitchController.value > 0
                        ? Offset(
                            math.Random().nextDouble() * 10 - 5,
                            math.Random().nextDouble() * 10 - 5,
                          )
                        : Offset.zero;

                    return Transform.translate(
                      offset: glitchOffset,
                      child: Opacity(
                        opacity: _logoOpacityAnimation.value,
                        child: Transform.scale(
                          scale: _logoScaleAnimation.value,
                          child: Container(
                            width: 180,
                            height: 180,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.neonGreen,
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.neonGreen
                                      .withOpacity(_glowAnimation.value * 0.6),
                                  blurRadius: 40 * _glowAnimation.value,
                                  spreadRadius: 15 * _glowAnimation.value,
                                ),
                                BoxShadow(
                                  color: AppColors.neonGreen
                                      .withOpacity(_glowAnimation.value * 0.3),
                                  blurRadius: 80 * _glowAnimation.value,
                                  spreadRadius: 30 * _glowAnimation.value,
                                ),
                              ],
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Inner hexagon pattern
                                CustomPaint(
                                  painter: HexagonPainter(
                                    color: AppColors.neonGreen,
                                    strokeWidth: 2,
                                  ),
                                  size: const Size(120, 120),
                                ),
                                // Center icon
                                Icon(
                                  Icons.terminal,
                                  size: 60,
                                  color: AppColors.neonGreen,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 50),

                // Typing text effect
                SizedBox(
                  height: 60,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Glitch shadow layers
                      if (_glitchController.value > 0) ...[
                        Transform.translate(
                          offset: const Offset(-3, -2),
                          child: Text(
                            _displayText,
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 8,
                              color: Colors.red.withOpacity(0.7),
                              fontFamily: 'monospace',
                            ),
                          ),
                        ),
                        Transform.translate(
                          offset: const Offset(3, 2),
                          child: Text(
                            _displayText,
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 8,
                              color: Colors.blue.withOpacity(0.7),
                              fontFamily: 'monospace',
                            ),
                          ),
                        ),
                      ],
                      // Main text
                      Text(
                        _displayText,
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 8,
                          color: AppColors.neonGreen,
                          fontFamily: 'monospace',
                          shadows: [
                            Shadow(
                              color: AppColors.neonGreen,
                              blurRadius: 20,
                            ),
                            Shadow(
                              color: AppColors.neonGreen,
                              blurRadius: 40,
                            ),
                          ],
                        ),
                      ),
                      // Blinking cursor
                      if (_textIndex < _fullText.length)
                        Positioned(
                          right: 0,
                          child: AnimatedOpacity(
                            opacity: _textIndex % 2 == 0 ? 1.0 : 0.0,
                            duration: const Duration(milliseconds: 500),
                            child: Container(
                              width: 3,
                              height: 32,
                              color: AppColors.neonGreen,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Loading text
                FadeTransition(
                  opacity: _textController,
                  child: Text(
                    '> INITIALIZING SYSTEM...',
                    style: TextStyle(
                      fontSize: 14,
                      letterSpacing: 2,
                      color: AppColors.neonGreen.withOpacity(0.7),
                      fontFamily: 'monospace',
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Loading indicator
                FadeTransition(
                  opacity: _textController,
                  child: SizedBox(
                    width: 200,
                    child: AnimatedBuilder(
                      animation: _circuitController,
                      builder: (context, child) {
                        return LinearProgressIndicator(
                          value: _circuitController.value,
                          backgroundColor: Colors.grey.shade900,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.neonGreen,
                          ),
                          minHeight: 2,
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Corner decorations
          Positioned(
            top: 40,
            left: 20,
            child: _buildCornerDecoration(),
          ),
          Positioned(
            top: 40,
            right: 20,
            child: Transform.scale(
              scaleX: -1,
              child: _buildCornerDecoration(),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 20,
            child: Transform.scale(
              scaleY: -1,
              child: _buildCornerDecoration(),
            ),
          ),
          Positioned(
            bottom: 40,
            right: 20,
            child: Transform.scale(
              scaleX: -1,
              scaleY: -1,
              child: _buildCornerDecoration(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCornerDecoration() {
    return FadeTransition(
      opacity: _textController,
      child: SizedBox(
        width: 40,
        height: 40,
        child: CustomPaint(
          painter: CornerBracketPainter(
            color: AppColors.neonGreen,
          ),
        ),
      ),
    );
  }
}

// Circuit board background painter
class CircuitBoardPainter extends CustomPainter {
  final double animation;
  final Color color;

  CircuitBoardPainter({required this.animation, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.1)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    final random = math.Random(42);

    // Draw circuit lines
    for (int i = 0; i < 20; i++) {
      final startX = random.nextDouble() * size.width;
      final startY = random.nextDouble() * size.height;
      final endX = startX + (random.nextDouble() * 200 - 100);
      final endY = startY + (random.nextDouble() * 200 - 100);

      final animatedProgress = (animation + i * 0.05) % 1.0;

      canvas.drawLine(
        Offset(startX, startY),
        Offset(
          startX + (endX - startX) * animatedProgress,
          startY + (endY - startY) * animatedProgress,
        ),
        paint,
      );

      // Draw nodes
      canvas.drawCircle(
        Offset(startX, startY),
        3,
        Paint()
          ..color = color.withOpacity(0.3)
          ..style = PaintingStyle.fill,
      );
    }
  }

  @override
  bool shouldRepaint(CircuitBoardPainter oldDelegate) => true;
}

// Hexagon painter for logo
class HexagonPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;

  HexagonPainter({required this.color, required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final path = Path();

    for (int i = 0; i < 6; i++) {
      final angle = (math.pi / 3) * i - math.pi / 2;
      final x = center.dx + radius * math.cos(angle);
      final y = center.dy + radius * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(HexagonPainter oldDelegate) => false;
}

// Corner bracket painter
class CornerBracketPainter extends CustomPainter {
  final Color color;

  CornerBracketPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;

    // Draw L-shaped bracket
    final path = Path()
      ..moveTo(size.width, 0)
      ..lineTo(0, 0)
      ..lineTo(0, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CornerBracketPainter oldDelegate) => false;
}