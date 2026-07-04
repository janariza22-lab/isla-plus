import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: Stack(children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF0D2535), Color(0xFF1A3A50), Color(0xFF0A1F2D)])),
          child: CustomPaint(painter: _GridPainter(), child: const SizedBox.expand()),
        ),

        Center(child: Container(
          width: 140, height: 200,
          decoration: BoxDecoration(
            color: const Color(0xFF1A3326),
            borderRadius: BorderRadius.circular(70),
            border: Border.all(color: AppColors.tq.withOpacity(0.2))),
          child: const Center(child: Text('🏝️', style: TextStyle(fontSize: 40))),
        )),

        ..._pins.map((p) => Positioned(
          left: p['x'] as double, top: p['y'] as double,
          child: _Pin(p['emoji'] as String, p['label'] as String, p['color'] as Color),
        )),

        SafeArea(child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.dark.withOpacity(0.9),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withOpacity(0.1))),
              child: const Row(children: [
                Icon(Icons.search, color: Colors.white24, size: 18),
                SizedBox(width: 8),
                Text('Buscar en el mapa…',
                  style: TextStyle(color: Colors.white24, fontSize: 12)),
              ]),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 32,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: ['🌊 Todo', '🦞 Comida', '🏨 Hoteles', '🏖️ Playas', '⛵ Tours']
                  .map((f) => Container(
                    margin: const EdgeInsets.only(right: 7),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.dark.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withOpacity(0.1))),
                    child: Text(f, style: const TextStyle(fontSize: 10, color: Colors.white60)),
                  )).toList(),
              ),
            ),
          ]),
        )),

        Positioned(
          bottom: 0, left: 0, right: 0,
          child: Container(
            margin: const EdgeInsets.all(14),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.dark.withOpacity(0.95),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withOpacity(0.1))),
            child: Row(children: [
              Container(
                width: 42, height: 42,
                decoration: BoxDecoration(
                  color: AppColors.coral.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10)),
                child: const Center(child: Text('🦞', style: TextStyle(fontSize: 20))),
              ),
              const SizedBox(width: 12),
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('El Cangrejal', style: TextStyle(fontSize: 13,
                  fontWeight: FontWeight.w600, color: Colors.white)),
                Text('Mariscos · Centro · 350 m',
                  style: TextStyle(fontSize: 10, color: Colors.white38)),
              ])),
              const Text('⭐ 4.7', style: TextStyle(fontSize: 11, color: AppColors.gold)),
            ]),
          ),
        ),
      ]),
    );
  }

  static const _pins = [
    {'x': 130.0, 'y': 180.0, 'emoji': '🦞', 'label': 'Restaurante', 'color': AppColors.coral},
    {'x': 200.0, 'y': 150.0, 'emoji': '🏨', 'label': 'Hotel', 'color': AppColors.ocean},
    {'x': 100.0, 'y': 130.0, 'emoji': '🏖️', 'label': 'Playa', 'color': AppColors.tq},
    {'x': 220.0, 'y': 250.0, 'emoji': '⛵', 'label': 'Tour', 'color': AppColors.ocean},
    {'x': 160.0, 'y': 300.0, 'emoji': '💊', 'label': 'Farmacia', 'color': AppColors.green},
  ];
}

class _Pin extends StatelessWidget {
  final String emoji, label;
  final Color color;
  const _Pin(this.emoji, this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: 32, height: 32,
        decoration: BoxDecoration(
          color: color.withOpacity(0.2), shape: BoxShape.circle,
          border: Border.all(color: color.withOpacity(0.5), width: 1.5)),
        child: Center(child: Text(emoji, style: const TextStyle(fontSize: 14))),
      ),
      Container(width: 1.5, height: 6, color: color.withOpacity(0.5)),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
        decoration: BoxDecoration(
          color: AppColors.dark.withOpacity(0.85),
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: Colors.white.withOpacity(0.15))),
        child: Text(label, style: const TextStyle(fontSize: 7, color: Colors.white70)),
      ),
    ]);
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.tq.withOpacity(0.04)
      ..strokeWidth = 0.5;
    for (double x = 0; x < size.width; x += 24) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += 24) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}