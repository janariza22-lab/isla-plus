import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../services/api_service.dart';
import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;
  String? _error;

  Future<void> _login() async {
    setState(() { _loading = true; _error = null; });
    try {
      final res = await ApiService.post('/auth/login', {
        'email': _emailCtrl.text.trim(),
        'password': _passCtrl.text,
      });
      if (res['token'] != null) {
        await ApiService.saveToken(res['token']);
        if (mounted) Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => const HomeScreen()));
      } else {
        setState(() { _error = res['message'] ?? 'Error al iniciar sesión'; });
      }
    } catch (e) {
      setState(() { _error = 'Error de conexión'; });
    } finally {
      setState(() { _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.ocean, Color(0xFF003F5C), AppColors.dark],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(children: [
              const SizedBox(height: 60),
              const Text('🏝️', style: TextStyle(fontSize: 52)),
              const SizedBox(height: 12),
              const Text('ISLA+', style: TextStyle(fontSize: 38,
                fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 3)),
              const SizedBox(height: 6),
              const Text('SAN ANDRÉS · COLOMBIA',
                style: TextStyle(fontSize: 11, color: Colors.white38, letterSpacing: 2.5)),
              const SizedBox(height: 48),
              _Input(controller: _emailCtrl, hint: 'Correo electrónico', icon: Icons.email_outlined),
              const SizedBox(height: 12),
              _Input(controller: _passCtrl, hint: 'Contraseña', icon: Icons.lock_outline, obscure: true),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!, style: const TextStyle(color: AppColors.coral, fontSize: 13)),
              ],
              const SizedBox(height: 20),
              SizedBox(width: double.infinity, height: 52,
                child: ElevatedButton(
                  onPressed: _loading ? null : _login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.tq, foregroundColor: AppColors.dark,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                  child: _loading
                    ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                    : const Text('Ingresar →',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                )),
              const SizedBox(height: 24),
              const Row(children: [
                Expanded(child: Divider(color: Colors.white12)),
                Padding(padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Text('o continúa con',
                    style: TextStyle(color: Colors.white30, fontSize: 12))),
                Expanded(child: Divider(color: Colors.white12)),
              ]),
              const SizedBox(height: 20),
              _SocialBtn(label: 'Continuar con Google', emoji: '🌐', onTap: () {}),
              const SizedBox(height: 10),
              _SocialBtn(label: 'Continuar con celular', emoji: '📱', onTap: () {}),
              const SizedBox(height: 28),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Text('¿Sin cuenta? ', style: TextStyle(color: Colors.white38, fontSize: 13)),
                GestureDetector(
                  onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const RegisterScreen())),
                  child: const Text('Regístrate gratis',
                    style: TextStyle(color: AppColors.tq, fontSize: 13, fontWeight: FontWeight.w600))),
              ]),
              const SizedBox(height: 40),
            ]),
          ),
        ),
      ),
    );
  }
}

class _Input extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscure;
  const _Input({required this.controller, required this.hint, required this.icon, this.obscure = false});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller, obscureText: obscure,
      keyboardType: obscure ? TextInputType.visiblePassword : TextInputType.emailAddress,
      style: const TextStyle(color: Colors.white70),
      decoration: InputDecoration(
        hintText: hint, hintStyle: const TextStyle(color: Colors.white30),
        prefixIcon: Icon(icon, color: Colors.white30, size: 20),
        filled: true, fillColor: Colors.white.withOpacity(0.07),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.12))),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.12))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.tq)),
      ),
    );
  }
}

class _SocialBtn extends StatelessWidget {
  final String label, emoji;
  final VoidCallback onTap;
  const _SocialBtn({required this.label, required this.emoji, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.07), borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.12))),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 14)),
        ]),
      ),
    );
  }
}