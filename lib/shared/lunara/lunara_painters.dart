import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'lunara_colors.dart';
import 'lunara_typography.dart';

/// Glowing Liquid Glass Crescent Moon + 4-Point Guiding Star emblem (Screen 01).
class LunaraCrescentEmblem extends StatelessWidget {
  final double size;
  const LunaraCrescentEmblem({super.key, this.size = 168});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size * 1.35,
      height: size * 1.35,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer dashed astrological ring
          Container(
            width: size * 1.32,
            height: size * 1.32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: LunaraColors.accentViolet.withValues(alpha: 0.25),
                width: 1,
              ),
            ),
          ),
          // Inner ring
          Container(
            width: size * 1.18,
            height: size * 1.18,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.10),
                width: 1,
              ),
            ),
          ),
          // Ambient aura
          Container(
            width: size * 1.08,
            height: size * 1.08,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  LunaraColors.accentViolet.withValues(alpha: 0.28),
                  LunaraColors.accentGold.withValues(alpha: 0.16),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          // Refractive halo orb
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                center: const Alignment(-0.35, -0.45),
                radius: 1.1,
                colors: [
                  Colors.white.withValues(alpha: 0.20),
                  LunaraColors.accentViolet.withValues(alpha: 0.12),
                  LunaraColors.bgMidnight.withValues(alpha: 0.72),
                ],
              ),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.26),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: LunaraColors.accentViolet.withValues(alpha: 0.30),
                  blurRadius: 36,
                  spreadRadius: -4,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.7),
                  blurRadius: 32,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: CustomPaint(painter: _CrescentEmblemPainter()),
          ),
        ],
      ),
    );
  }
}

class _CrescentEmblemPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width * 0.48, size.height * 0.50);
    final r = size.width * 0.28;

    // Soft gold glow behind moon
    final glowPaint = Paint()
      ..color = LunaraColors.accentGold.withValues(alpha: 0.25)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18);
    canvas.drawCircle(c, r * 1.1, glowPaint);

    // Crescent path via difference of two circles
    final outerCircle = Path()..addOval(Rect.fromCircle(center: c, radius: r));
    final innerCircle = Path()
      ..addOval(
        Rect.fromCircle(
          center: Offset(c.dx + r * 0.42, c.dy - r * 0.12),
          radius: r * 0.84,
        ),
      );
    final crescent = Path.combine(
      PathOperation.difference,
      outerCircle,
      innerCircle,
    );

    final moonPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white,
          Color(0xFFFDF4D8),
          LunaraColors.accentGold,
          LunaraColors.accentViolet,
        ],
      ).createShader(Rect.fromCircle(center: c, radius: r));
    canvas.drawPath(crescent, moonPaint);

    // 4-point guiding star nested inside crescent
    final starCenter = Offset(size.width * 0.62, size.height * 0.44);
    final starR = size.width * 0.12;
    final starPath = Path()
      ..moveTo(starCenter.dx, starCenter.dy - starR)
      ..quadraticBezierTo(
        starCenter.dx + starR * 0.15,
        starCenter.dy - starR * 0.15,
        starCenter.dx + starR,
        starCenter.dy,
      )
      ..quadraticBezierTo(
        starCenter.dx + starR * 0.15,
        starCenter.dy + starR * 0.15,
        starCenter.dx,
        starCenter.dy + starR,
      )
      ..quadraticBezierTo(
        starCenter.dx - starR * 0.15,
        starCenter.dy + starR * 0.15,
        starCenter.dx - starR,
        starCenter.dy,
      )
      ..quadraticBezierTo(
        starCenter.dx - starR * 0.15,
        starCenter.dy - starR * 0.15,
        starCenter.dx,
        starCenter.dy - starR,
      )
      ..close();

    canvas.drawPath(
      starPath,
      Paint()
        ..color = LunaraColors.accentGold.withValues(alpha: 0.7)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawPath(starPath, Paint()..color = Colors.white);

    // Tiny accent sparkles
    final dotPaint = Paint()..color = LunaraColors.accentGold;
    canvas.drawCircle(
      Offset(size.width * 0.34, size.height * 0.28),
      1.8,
      Paint()..color = Colors.white.withValues(alpha: 0.85),
    );
    canvas.drawCircle(
      Offset(size.width * 0.68, size.height * 0.72),
      2.0,
      dotPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Translucent Liquid Glass Tarot Card (front or back).
class TarotCardVisual extends StatelessWidget {
  final String numeral;
  final String titleEn;
  final String titleVi;
  final bool faceDown;
  final double width;
  final double height;
  final bool selected;
  final String symbol;

  const TarotCardVisual({
    super.key,
    this.numeral = 'XVII',
    this.titleEn = 'The Star',
    this.titleVi = 'Ngôi Sao Hy Vọng',
    this.faceDown = false,
    this.width = 180,
    this.height = 272,
    this.selected = false,
    this.symbol = '✦',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: selected
              ? [
                  LunaraColors.accentGold,
                  LunaraColors.accentViolet.withValues(alpha: 0.7),
                  LunaraColors.accentGold.withValues(alpha: 0.6),
                ]
              : [
                  Colors.white.withValues(alpha: 0.35),
                  LunaraColors.accentViolet.withValues(alpha: 0.20),
                  Colors.white.withValues(alpha: 0.08),
                ],
        ),
        boxShadow: [
          BoxShadow(
            color: (selected
                    ? LunaraColors.accentGold
                    : LunaraColors.accentViolet)
                .withValues(alpha: selected ? 0.35 : 0.22),
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1F1642),
              Color(0xFF130E29),
              Color(0xFF0A071A),
            ],
          ),
          border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
        ),
        padding: EdgeInsets.all(width * 0.08),
        child: faceDown ? _buildBack() : _buildFront(),
      ),
    );
  }

  Widget _buildBack() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: LunaraColors.accentGold.withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '☽ ✦ ☾',
            style: TextStyle(
              color: LunaraColors.accentGold.withValues(alpha: 0.9),
              fontSize: width * 0.11,
            ),
          ),
          SizedBox(height: height * 0.05),
          Container(
            width: width * 0.38,
            height: width * 0.38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: LunaraColors.accentGold.withValues(alpha: 0.45),
              ),
              gradient: RadialGradient(
                colors: [
                  LunaraColors.accentGold.withValues(alpha: 0.25),
                  Colors.transparent,
                ],
              ),
            ),
            child: Center(
              child: Text(
                '✦',
                style: TextStyle(
                  color: LunaraColors.accentGold,
                  fontSize: width * 0.18,
                ),
              ),
            ),
          ),
          SizedBox(height: height * 0.05),
          Text(
            'LUNARA',
            style: LunaraTypography.displaySmall(
              fontSize: width * 0.095,
              color: LunaraColors.accentGold.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFront() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              numeral,
              style: LunaraTypography.displaySmall(
                fontSize: width * 0.072,
                color: LunaraColors.accentGold,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                color: LunaraColors.accentGold.withValues(alpha: 0.12),
                border: Border.all(
                  color: LunaraColors.accentGold.withValues(alpha: 0.30),
                ),
              ),
              child: Text(
                'TAROT',
                style: LunaraTypography.caption(
                  fontSize: math.max(7, width * 0.045),
                  color: LunaraColors.accentGold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            Text(
              '✦',
              style: TextStyle(
                color: LunaraColors.accentGold.withValues(alpha: 0.8),
                fontSize: width * 0.07,
              ),
            ),
          ],
        ),
        // Central mystical star glyph
        Container(
          width: width * 0.52,
          height: width * 0.52,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                LunaraColors.accentGold.withValues(alpha: 0.28),
                LunaraColors.accentViolet.withValues(alpha: 0.15),
                Colors.transparent,
              ],
            ),
            border: Border.all(
              color: LunaraColors.accentGold.withValues(alpha: 0.35),
            ),
          ),
          child: Center(
            child: Text(
              symbol,
              style: TextStyle(
                fontSize: width * 0.24,
                color: LunaraColors.accentGold,
                shadows: [
                  Shadow(
                    color: LunaraColors.accentGold.withValues(alpha: 0.8),
                    blurRadius: 16,
                  ),
                ],
              ),
            ),
          ),
        ),
        Column(
          children: [
            Divider(color: Colors.white.withValues(alpha: 0.12), height: 12),
            Text(
              titleEn,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: LunaraTypography.displaySmall(
                fontSize: width * 0.095,
                color: LunaraColors.textPrimary,
              ),
            ),
            Text(
              titleVi,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: LunaraTypography.serifItalic(
                fontSize: width * 0.072,
                color: LunaraColors.accentGold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Interactive Palm Silhouette & 4 Main Lines painter (Screens 03, 14, 15, 16).
class PalmOverlayWidget extends StatelessWidget {
  final int activeLineIndex; // -1 = all, 0 = Tâm, 1 = Trí, 2 = Sinh, 3 = Vận mệnh
  final double? scanProgress; // 0..1 for animated scan line
  final double size;

  const PalmOverlayWidget({
    super.key,
    this.activeLineIndex = -1,
    this.scanProgress,
    this.size = 240,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 1.12,
      child: CustomPaint(
        painter: _PalmLinesPainter(
          activeLineIndex: activeLineIndex,
          scanProgress: scanProgress,
        ),
      ),
    );
  }
}

class _PalmLinesPainter extends CustomPainter {
  final int activeLineIndex;
  final double? scanProgress;

  _PalmLinesPainter({
    required this.activeLineIndex,
    required this.scanProgress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Hand silhouette outline
    final handPath = Path()
      ..moveTo(w * 0.30, h * 0.92)
      ..lineTo(w * 0.26, h * 0.68)
      // Thumb
      ..quadraticBezierTo(w * 0.10, h * 0.56, w * 0.14, h * 0.44)
      ..quadraticBezierTo(w * 0.19, h * 0.40, w * 0.27, h * 0.50)
      // Index finger
      ..lineTo(w * 0.29, h * 0.18)
      ..quadraticBezierTo(w * 0.33, h * 0.10, w * 0.38, h * 0.18)
      ..lineTo(w * 0.39, h * 0.40)
      // Middle finger
      ..lineTo(w * 0.44, h * 0.10)
      ..quadraticBezierTo(w * 0.49, h * 0.03, w * 0.54, h * 0.10)
      ..lineTo(w * 0.54, h * 0.39)
      // Ring finger
      ..lineTo(w * 0.60, h * 0.14)
      ..quadraticBezierTo(w * 0.65, h * 0.08, w * 0.69, h * 0.16)
      ..lineTo(w * 0.66, h * 0.43)
      // Pinky
      ..lineTo(w * 0.74, h * 0.26)
      ..quadraticBezierTo(w * 0.79, h * 0.21, w * 0.82, h * 0.28)
      ..lineTo(w * 0.75, h * 0.62)
      ..quadraticBezierTo(w * 0.74, h * 0.80, w * 0.66, h * 0.92)
      ..close();

    // Subtle glass fill
    canvas.drawPath(
      handPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            LunaraColors.accentViolet.withValues(alpha: 0.12),
            LunaraColors.accentGold.withValues(alpha: 0.06),
          ],
        ).createShader(Rect.fromLTWH(0, 0, w, h)),
    );

    canvas.drawPath(
      handPath,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.26)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    // 4 main palm lines
    final lines = [
      // 0: Tâm đạo (Heart line - rose)
      (
        Path()
          ..moveTo(w * 0.72, h * 0.52)
          ..quadraticBezierTo(w * 0.54, h * 0.50, w * 0.36, h * 0.44),
        LunaraColors.accentRose,
      ),
      // 1: Trí đạo (Head line - cyan)
      (
        Path()
          ..moveTo(w * 0.32, h * 0.54)
          ..quadraticBezierTo(w * 0.52, h * 0.57, w * 0.69, h * 0.63),
        LunaraColors.accentCyan,
      ),
      // 2: Sinh đạo (Life line - mint)
      (
        Path()
          ..moveTo(w * 0.33, h * 0.55)
          ..quadraticBezierTo(w * 0.46, h * 0.68, w * 0.44, h * 0.86),
        LunaraColors.accentMint,
      ),
      // 3: Vận mệnh (Fate line - gold)
      (
        Path()
          ..moveTo(w * 0.52, h * 0.88)
          ..quadraticBezierTo(w * 0.53, h * 0.68, w * 0.50, h * 0.46),
        LunaraColors.accentGold,
      ),
    ];

    for (var i = 0; i < lines.length; i++) {
      final (path, color) = lines[i];
      final isHighlighted = activeLineIndex == -1 || activeLineIndex == i;
      final alpha = isHighlighted ? 1.0 : 0.25;

      if (isHighlighted) {
        canvas.drawPath(
          path,
          Paint()
            ..color = color.withValues(alpha: 0.45)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 6
            ..strokeCap = StrokeCap.round
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
        );
      }

      canvas.drawPath(
        path,
        Paint()
          ..color = color.withValues(alpha: alpha)
          ..style = PaintingStyle.stroke
          ..strokeWidth = isHighlighted ? 2.6 : 1.5
          ..strokeCap = StrokeCap.round,
      );
    }

    // Optional scanning laser beam
    if (scanProgress != null) {
      final y = h * (0.12 + 0.78 * scanProgress!);
      final beamRect = Rect.fromLTWH(w * 0.10, y - 16, w * 0.80, 32);
      canvas.drawRect(
        beamRect,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              LunaraColors.accentGold.withValues(alpha: 0.35),
              Colors.transparent,
            ],
          ).createShader(beamRect),
      );
      canvas.drawLine(
        Offset(w * 0.12, y),
        Offset(w * 0.88, y),
        Paint()
          ..color = LunaraColors.accentGold
          ..strokeWidth = 1.8,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _PalmLinesPainter oldDelegate) =>
      oldDelegate.activeLineIndex != activeLineIndex ||
      oldDelegate.scanProgress != scanProgress;
}

/// Interactive Orion / Lạp Hộ Constellation Sky Map (Screen 27).
class ConstellationMapWidget extends StatelessWidget {
  final double height;
  const ConstellationMapWidget({super.key, this.height = 250});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const RadialGradient(
          center: Alignment(0, -0.2),
          radius: 1.1,
          colors: [
            Color(0xFF1A2250),
            Color(0xFF0B0E24),
            LunaraColors.bgVoid,
          ],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: CustomPaint(painter: _OrionPainter()),
      ),
    );
  }
}

class _OrionPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Celestial coordinate arcs
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawCircle(Offset(w * 0.5, h * 0.5), w * 0.42, gridPaint);
    canvas.drawCircle(Offset(w * 0.5, h * 0.5), w * 0.26, gridPaint);

    // Orion key stars
    final betelgeuse = Offset(w * 0.36, h * 0.24);
    final bellatrix = Offset(w * 0.62, h * 0.28);
    final alnitak = Offset(w * 0.44, h * 0.50);
    final alnilam = Offset(w * 0.50, h * 0.52);
    final mintaka = Offset(w * 0.56, h * 0.54);
    final saiph = Offset(w * 0.39, h * 0.78);
    final rigel = Offset(w * 0.66, h * 0.75);

    final linePaint = Paint()
      ..color = LunaraColors.accentCyan.withValues(alpha: 0.55)
      ..strokeWidth = 1.4;

    void link(Offset a, Offset b) => canvas.drawLine(a, b, linePaint);

    link(betelgeuse, bellatrix);
    link(betelgeuse, alnitak);
    link(bellatrix, mintaka);
    link(alnitak, alnilam);
    link(alnilam, mintaka);
    link(alnitak, saiph);
    link(mintaka, rigel);
    link(saiph, rigel);

    void drawStar(Offset p, double r, Color c) {
      canvas.drawCircle(
        p,
        r * 3,
        Paint()
          ..color = c.withValues(alpha: 0.32)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
      canvas.drawCircle(p, r, Paint()..color = Colors.white);
    }

    drawStar(betelgeuse, 4.2, const Color(0xFFFFA566));
    drawStar(bellatrix, 3.2, LunaraColors.accentCyan);
    drawStar(alnitak, 3.2, LunaraColors.accentGold);
    drawStar(alnilam, 3.6, LunaraColors.accentGold);
    drawStar(mintaka, 3.2, LunaraColors.accentGold);
    drawStar(saiph, 3.0, LunaraColors.accentViolet);
    drawStar(rigel, 4.6, LunaraColors.accentCyan);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// 12-House Placidus Astrology Birth Chart Wheel (Screen 28).
class BirthChartWheelWidget extends StatelessWidget {
  final double size;
  const BirthChartWheelWidget({super.key, this.size = 246});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _BirthChartPainter()),
    );
  }
}

class _BirthChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final outerR = size.width * 0.47;
    final midR = size.width * 0.36;
    final innerR = size.width * 0.22;

    // Background disc
    canvas.drawCircle(
      c,
      outerR,
      Paint()
        ..shader = RadialGradient(
          colors: [
            LunaraColors.bgAurora.withValues(alpha: 0.35),
            LunaraColors.bgMidnight.withValues(alpha: 0.85),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: outerR)),
    );

    final ringPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    canvas.drawCircle(c, outerR, ringPaint);
    canvas.drawCircle(c, midR, ringPaint);
    canvas.drawCircle(
      c,
      innerR,
      Paint()
        ..color = LunaraColors.accentGold.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    // 12 House spokes
    for (var i = 0; i < 12; i++) {
      final angle = (i * 30) * math.pi / 180;
      final p1 = Offset(c.dx + innerR * math.cos(angle), c.dy + innerR * math.sin(angle));
      final p2 = Offset(c.dx + outerR * math.cos(angle), c.dy + outerR * math.sin(angle));
      canvas.drawLine(
        p1,
        p2,
        Paint()
          ..color = Colors.white.withValues(alpha: i % 3 == 0 ? 0.35 : 0.12)
          ..strokeWidth = i % 3 == 0 ? 1.4 : 0.9,
      );
    }

    // Aspect lines inside inner circle (Trine = cyan, Sextile = gold, Square = rose)
    Offset pt(double deg) {
      final rad = deg * math.pi / 180;
      return Offset(c.dx + innerR * math.cos(rad), c.dy + innerR * math.sin(rad));
    }

    void aspect(double a, double b, Color color) {
      canvas.drawLine(
        pt(a),
        pt(b),
        Paint()
          ..color = color.withValues(alpha: 0.8)
          ..strokeWidth = 1.4,
      );
    }

    aspect(20, 140, LunaraColors.accentCyan); // Trine
    aspect(140, 260, LunaraColors.accentCyan); // Trine
    aspect(50, 110, LunaraColors.accentGold); // Sextile
    aspect(200, 290, LunaraColors.accentRose); // Square

    // Planet dots
    for (final (deg, color) in [
      (20.0, LunaraColors.accentGold),
      (140.0, LunaraColors.accentViolet),
      (260.0, LunaraColors.accentRose),
      (50.0, LunaraColors.accentCyan),
      (290.0, LunaraColors.accentMint),
    ]) {
      final p = Offset(
        c.dx + ((midR + innerR) / 2) * math.cos(deg * math.pi / 180),
        c.dy + ((midR + innerR) / 2) * math.sin(deg * math.pi / 180),
      );
      canvas.drawCircle(p, 4.2, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
