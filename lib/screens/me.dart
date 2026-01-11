// ignore_for_file: unused_import, deprecated_member_use

import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/widgets/contact.dart';

class Me extends StatefulWidget {
  const Me({super.key});

  @override
  State<Me> createState() => _MeState();
}

class _MeState extends State<Me> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _orbitController;

  final List<TechItem> _techStack = [
    // Top Row
    TechItem(
      "Figma",
      Colors.purpleAccent,
      Icons.brush,
      const Offset(-160, -280),
    ),
    TechItem("React", Colors.cyanAccent, Icons.code, const Offset(-110, -300)),
    TechItem("C", Colors.blueGrey, Icons.copyright, const Offset(-60, -290)),
    TechItem("Node", Colors.green, Icons.dns, const Offset(0, -310)),
    TechItem(
      "Redux",
      Colors.deepPurple,
      Icons.change_circle,
      const Offset(60, -290),
    ),
    TechItem("JS", Colors.yellow, Icons.javascript, const Offset(110, -300)),
    TechItem("CSS", Colors.blueAccent, Icons.css, const Offset(160, -280)),
    TechItem(
      "Xd",
      Colors.pink,
      Icons.design_services,
      const Offset(-120, -200),
    ),
    TechItem(
      "Next",
      Colors.white,
      Icons.arrow_forward,
      const Offset(-70, -220),
    ),
    TechItem(
      "Gatsby",
      Colors.deepPurpleAccent,
      Icons.explore,
      const Offset(-20, -230),
    ),
    TechItem("AI", Colors.orange, Icons.psychology, const Offset(30, -230)),
    TechItem("Express", Colors.grey, Icons.train, const Offset(80, -220)),
    TechItem(
      "Mongo",
      Colors.greenAccent,
      Icons.storage,
      const Offset(130, -200),
    ),
  ];

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _orbitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 51, 18, 110),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: screenHeight * 0.9, // Adjust this multiplier as needed
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final center = Offset(
                      constraints.maxWidth / 2,
                      constraints.maxHeight * 0.75,
                    );
                    return Stack(
                      children: [
                        // 1. Orbit Rings Background
                        Positioned.fill(
                          child: CustomPaint(
                            painter: OrbitPainter(
                              center: center,
                              animationValue: _orbitController,
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: CustomPaint(
                            painter: ConnectionPainter(
                              center: center,
                              items: _techStack,
                            ),
                          ),
                        ),
                        ..._techStack.map((item) {
                          return Positioned(
                            left: center.dx + item.relativeOffset.dx - 20,
                            top: center.dy + item.relativeOffset.dy - 20,
                            child: TechBubble(item: item),
                          );
                        }),
                        Positioned(
                          left: center.dx - 40,
                          top: center.dy - 40,
                          child: AnimatedBuilder(
                            animation: _pulseController,
                            builder: (context, child) {
                              return Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: const LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Color(0xFF8E2DE2),
                                      Color(0xFF4A00E0),
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xFF8E2DE2,
                                      ).withOpacity(0.6),
                                      blurRadius:
                                          20 + (10 * _pulseController.value),
                                      spreadRadius:
                                          5 + (5 * _pulseController.value),
                                    ),
                                    BoxShadow(
                                      color: Colors.white.withOpacity(0.5),
                                      blurRadius: 50,
                                      spreadRadius: -20,
                                    ),
                                  ],
                                ),
                                child: const Center(
                                  child: Icon(
                                    Icons.functions,
                                    color: Colors.white,
                                    size: 40,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const Positioned(
                          top:40, // Reduced top padding since we are in SafeArea
                          left: 20,
                          right: 20,
                          child: HeaderText(),
                        ),
                      ],
                    );
                  },
                ),
              ),
              ContactMeSection(
                instagramUrl: '',
                linkedinUrl: '',
                githubUrl: '',
                email: '',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TechItem {
  final String label;
  final Color color;
  final IconData icon;
  final Offset relativeOffset;

  TechItem(this.label, this.color, this.icon, this.relativeOffset);
}

class TechBubble extends StatelessWidget {
  final TechItem item;

  const TechBubble({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 30, 10, 70),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withOpacity(0.2)),
            boxShadow: [
              BoxShadow(
                color: item.color.withOpacity(0.4),
                blurRadius: 10,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Icon(item.icon, color: item.color, size: 20),
        ),
      ],
    );
  }
}

class HeaderText extends StatelessWidget {
  const HeaderText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w300,
              fontFamily: 'Arial',
              color: Colors.white,
              height: 1.2,
            ),
            children: [
              TextSpan(
                text: "I'm currently looking to join a ",
                style: GoogleFonts.poppins(fontWeight: FontWeight.w300),
              ),
              WidgetSpan(
                child: ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (bounds) => LinearGradient(
                    colors: [Colors.purpleAccent, Colors.cyanAccent],
                  ).createShader(bounds),
                  child: const Text(
                    "cross-functional team",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 10),
        Text(
          "that values improving people's lives through accessible design",
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 16,
            color: Colors.white.withOpacity(0.7),
            fontWeight: FontWeight.w300,
          ),
        ),
      ],
    );
  }
}

// --- Custom Painters ---

class ConnectionPainter extends CustomPainter {
  final Offset center;
  final List<TechItem> items;

  ConnectionPainter({required this.center, required this.items});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    for (var item in items) {
      final endPoint = Offset(
        center.dx + item.relativeOffset.dx,
        center.dy + item.relativeOffset.dy,
      );

      final gradient = LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        colors: [
          const Color(0xFF8E2DE2).withOpacity(0.6),
          const Color(0xFF8E2DE2).withOpacity(0.0),
        ],
        stops: const [0.0, 0.7],
      );

      final Rect pathRect = Rect.fromPoints(center, endPoint);
      paint.shader = gradient.createShader(pathRect);

      final Path path = Path();
      path.moveTo(center.dx, center.dy);

      final controlPoint1 = Offset(center.dx, center.dy - 100);
      final controlPoint2 = Offset(endPoint.dx, endPoint.dy + 50);

      path.cubicTo(
        controlPoint1.dx,
        controlPoint1.dy,
        controlPoint2.dx,
        controlPoint2.dy,
        endPoint.dx,
        endPoint.dy,
      );

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class OrbitPainter extends CustomPainter {
  final Offset center;
  final Animation<double> animationValue;

  OrbitPainter({required this.center, required this.animationValue})
    : super(repaint: animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..color = Colors.white.withOpacity(0.1);

    _drawRing(canvas, ringPaint, 250, 60);
    _drawRing(canvas, ringPaint, 350, 80);
    _drawRing(canvas, ringPaint, 450, 100);

    final Paint particlePaint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.white.withOpacity(0.4);

    _drawParticle(canvas, particlePaint, 250, 60, 1.0);
    _drawParticle(canvas, particlePaint, 350, 80, -0.7);
    _drawParticle(canvas, particlePaint, 450, 100, 0.5);
  }

  void _drawRing(Canvas canvas, Paint paint, double radiusX, double radiusY) {
    canvas.drawOval(
      Rect.fromCenter(center: center, width: radiusX * 2, height: radiusY * 2),
      paint,
    );
  }

  void _drawParticle(
    Canvas canvas,
    Paint paint,
    double radiusX,
    double radiusY,
    double speedMultiplier,
  ) {
    final double angle = (animationValue.value * 2 * math.pi * speedMultiplier);

    final double x = center.dx + radiusX * math.cos(angle);
    final double y = center.dy + radiusY * math.sin(angle);

    canvas.drawCircle(Offset(x, y), 3, paint);
  }

  @override
  bool shouldRepaint(covariant OrbitPainter oldDelegate) => true;
}
