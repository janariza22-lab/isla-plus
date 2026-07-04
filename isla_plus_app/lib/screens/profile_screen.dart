import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../services/api_service.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: CustomScrollView(slivers: [
        SliverToBoxAdapter(child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.ocean, Color(0xFF003F5C), AppColors.dark])),
          child: SafeArea(bottom: false, child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 32),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Text('Mi perfil', style: TextStyle(fontSize: 18,
                  fontWeight: FontWeight.bold, color: Colors.white)),
                const Icon(Icons.settings_outlined, color: Colors.white54, size: 22),
              ]),
              const SizedBox(height: 20),
              Stack(children: [
                Container(
                  width: 64, height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(colors: [AppColors.tq, AppColors.gold]),
                    border: Border.all(color: Colors.white24, width: 2.5)),
                  child: const Center(child: Text('JM', style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.dark)))),
                Positioned(bottom: 0, right: 0, child: Container(
                  width: 20, height: 20,
                  decoration: BoxDecoration(
                    color: AppColors.tq, shape: BoxShape.circle,
                    border: Border.all(color: AppColors.dark, width: 1.5)),
                  child: const Icon(Icons.edit, size: 10, color: AppColors.dark))),
              ]),
              const SizedBox(height: 10),
              const Text('Juan Mena', style: TextStyle(fontSize: 18,
                fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.tq.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.tq.withOpacity(0.3))),
                child: const Text('🌴 Turista', style: TextStyle(
                  fontSize: 11, color: AppColors.tq, fontWeight: FontWeight.w600))),
            ]),
          )),
        )),

        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF0A2540), Color(0xFF0D3060)]),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.tq.withOpacity(0.2))),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('MIS PUNTOS ISLA+', style: TextStyle(
                fontSize: 9, color: Colors.white38, letterSpacing: 1.2)),
              const SizedBox(height: 4),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('1.240', style: TextStyle(fontSize: 28,
                    fontWeight: FontWeight.bold, color: AppColors.tq)),
                  Text('≈ \$12.400 en descuentos',
                    style: TextStyle(fontSize: 10, color: Colors.white38)),
                ]),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.gold.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.gold.withOpacity(0.35))),
                  child: const Text('🥈 Silver', style: TextStyle(
                    fontSize: 11, color: AppColors.gold, fontWeight: FontWeight.w600))),
              ]),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: 0.62,
                  backgroundColor: Colors.white.withOpacity(0.08),
                  valueColor: const AlwaysStoppedAnimation(AppColors.tq),
                  minHeight: 4)),
              const SizedBox(height: 5),
              const Text('760 pts para Gold 🥇',
                style: TextStyle(fontSize: 9, color: Colors.white30)),
            ]),
          ),
        )),

        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 6, 14, 6),
          child: Row(children: [
            _Stat('8', 'Reservas'), const SizedBox(width: 6),
            _Stat('14', 'Pedidos'), const SizedBox(width: 6),
            _Stat('23', 'Favoritos'), const SizedBox(width: 6),
            _Stat('5', 'Compras'),
          ]),
        )),

        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
          child: Column(children: [
            _MenuItem(Icons.calendar_today_outlined, 'Mis reservas',
              'Restaurantes, hoteles, tours', badge: '2'),
            _MenuItem(Icons.delivery_dining_outlined, 'Mis pedidos', 'Domicilios y compras'),
            _MenuItem(Icons.favorite_outline, 'Favoritos', 'Lugares y negocios guardados'),
            _MenuItem(Icons.star_outline, 'Puntos y beneficios', '1.240 pts · Nivel Silver'),
            _MenuItem(Icons.notifications_outlined, 'Notificaciones',
              'Gestionar alertas', badge: '3'),
            _MenuItem(Icons.edit_outlined, 'Editar perfil', 'Foto, nombre, idioma'),
            _MenuItem(Icons.settings_outlined, 'Configuración', 'Idioma, contraseña, cuenta'),
          ]),
        )),

        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 30),
          child: GestureDetector(
            onTap: () async {
              await ApiService.clearToken();
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false);
              }
            },
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.coral.withOpacity(0.07),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.coral.withOpacity(0.2))),
              child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.logout, color: AppColors.coral, size: 18),
                SizedBox(width: 8),
                Text('Cerrar sesión', style: TextStyle(
                  color: AppColors.coral, fontWeight: FontWeight.w600, fontSize: 13)),
              ]),
            ),
          ),
        )),
      ]),
    );
  }
}

class _Stat extends StatelessWidget {
  final String num, label;
  const _Stat(this.num, this.label);
  @override
  Widget build(BuildContext context) {
    return Expanded(child: Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: Colors.white.withOpacity(0.07))),
      child: Column(children: [
        Text(num, style: const TextStyle(fontSize: 18,
          fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 8, color: Colors.white38)),
      ]),
    ));
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final String? badge;
  const _MenuItem(this.icon, this.title, this.subtitle, {this.badge});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.07))),
      child: Row(children: [
        Container(
          width: 32, height: 32,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.06),
            borderRadius: BorderRadius.circular(9)),
          child: Icon(icon, size: 16, color: Colors.white54),
        ),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 12,
            fontWeight: FontWeight.w500, color: Colors.white)),
          Text(subtitle, style: const TextStyle(fontSize: 10, color: Colors.white38)),
        ])),
        if (badge != null) Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: BoxDecoration(color: AppColors.coral,
            borderRadius: BorderRadius.circular(10)),
          child: Text(badge!, style: const TextStyle(fontSize: 9,
            fontWeight: FontWeight.bold, color: Colors.white))),
        const SizedBox(width: 6),
        const Icon(Icons.chevron_right, color: Colors.white24, size: 18),
      ]),
    );
  }
}