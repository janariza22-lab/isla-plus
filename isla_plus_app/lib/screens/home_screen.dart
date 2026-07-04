import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'businesses_screen.dart';
import 'map_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;

  final _screens = const [
    _HomeTab(),
    MapScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: _screens[_tab],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.white10, width: 0.5))),
        child: BottomNavigationBar(
          currentIndex: _tab,
          onTap: (i) => setState(() => _tab = i),
          backgroundColor: AppColors.dark,
          selectedItemColor: AppColors.tq,
          unselectedItemColor: Colors.white30,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Inicio'),
            BottomNavigationBarItem(icon: Icon(Icons.map_outlined), activeIcon: Icon(Icons.map), label: 'Mapa'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Perfil'),
          ],
        ),
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(slivers: [
      SliverToBoxAdapter(child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft, end: Alignment.bottomRight,
            colors: [AppColors.ocean, Color(0xFF003F5C), AppColors.dark])),
        child: SafeArea(bottom: false, child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 32),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('ISLA+', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,
                  color: Colors.white, letterSpacing: 1.5)),
                Text('San Andrés · Colombia',
                  style: TextStyle(fontSize: 10, color: Colors.white38, letterSpacing: 1)),
              ]),
              Row(children: [
                const Icon(Icons.notifications_outlined, color: Colors.white54, size: 22),
                const SizedBox(width: 12),
                Container(
                  width: 34, height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(colors: [AppColors.tq, AppColors.gold]),
                    border: Border.all(color: Colors.white24, width: 1.5)),
                  child: const Center(child: Text('J',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.dark)))),
              ]),
            ]),
            const SizedBox(height: 16),
            const Text('Buenos días', style: TextStyle(fontSize: 12, color: Colors.white54)),
            const Text('Juan Mena',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white24)),
              child: const Row(mainAxisSize: MainAxisSize.min, children: [
                Text('☀️ 29°C · Viento suave',
                  style: TextStyle(fontSize: 11, color: Colors.white70)),
              ]),
            ),
          ]),
        )),
      )),

      SliverToBoxAdapter(child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.06),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withOpacity(0.09))),
          child: const Row(children: [
            Icon(Icons.search, color: Colors.white24, size: 18),
            SizedBox(width: 8),
            Text('Buscar en San Andrés…',
              style: TextStyle(color: Colors.white24, fontSize: 13)),
          ]),
        ),
      )),

      SliverToBoxAdapter(child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 6, 14, 8),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(colors: [Color(0xFF0A2540), Color(0xFF0D3060)]),
            border: Border.all(color: AppColors.tq.withOpacity(0.2))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.tq.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.tq.withOpacity(0.35))),
              child: const Text('⚡ OFERTA CERCA DE TI',
                style: TextStyle(fontSize: 8, color: AppColors.tq,
                  fontWeight: FontWeight.bold, letterSpacing: 0.8)),
            ),
            const SizedBox(height: 8),
            const Text('Pizza Napolitana · El Cangrejal',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 4),
            const Text('A 350 m · Solo usuarios ISLA+',
              style: TextStyle(fontSize: 10, color: Colors.white38)),
            const SizedBox(height: 10),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Row(children: [
                _TimerPill('18'),
                const Text(' : ', style: TextStyle(color: Colors.white38)),
                _TimerPill('42'),
                const SizedBox(width: 6),
                const Text('min', style: TextStyle(fontSize: 9, color: Colors.white38)),
              ]),
              const Text('40%', style: TextStyle(fontSize: 24,
                fontWeight: FontWeight.bold, color: AppColors.tq)),
            ]),
          ]),
        ),
      )),

      SliverToBoxAdapter(child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Text('Explorar', style: TextStyle(fontSize: 11, color: Colors.white38,
            fontWeight: FontWeight.w600, letterSpacing: 1.2)),
          GestureDetector(
            onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const BusinessesScreen())),
            child: const Text('Ver todos →',
              style: TextStyle(fontSize: 10, color: AppColors.tq))),
        ]),
      )),

      SliverToBoxAdapter(child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 4,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        childAspectRatio: 0.85,
        children: const [
          _CategoryIcon('🦞', 'Restaurantes', AppColors.coral),
          _CategoryIcon('🏨', 'Hoteles', AppColors.ocean),
          _CategoryIcon('⛵', 'Tours', Color(0xFF0F6E56)),
          _CategoryIcon('🛍️', 'Tiendas', Color(0xFF534AB7)),
          _CategoryIcon('🛵', 'Domicilios', Color(0xFF854F0B)),
          _CategoryIcon('💼', 'Empleos', Color(0xFF3B6D11)),
          _CategoryIcon('🏝️', 'Ayuda', Color(0xFF534AB7)),
          _CategoryIcon('🚨', 'Alertas', Color(0xFFA32D2D)),
        ],
      )),

      const SliverToBoxAdapter(child: SizedBox(height: 20)),
    ]);
  }
}

class _TimerPill extends StatelessWidget {
  final String value;
  const _TimerPill(this.value);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.white.withOpacity(0.15))),
      child: Text(value, style: const TextStyle(fontSize: 13,
        fontWeight: FontWeight.bold, color: Colors.white)),
    );
  }
}

class _CategoryIcon extends StatelessWidget {
  final String emoji, label;
  final Color color;
  const _CategoryIcon(this.emoji, this.label, this.color);
  @override
  Widget build(BuildContext context) {
    return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Container(
        width: 42, height: 42,
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.06))),
        child: Center(child: Text(emoji, style: const TextStyle(fontSize: 18))),
      ),
      const SizedBox(height: 5),
      Text(label, style: const TextStyle(fontSize: 8.5, color: Colors.white54),
        textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis),
    ]);
  }
}