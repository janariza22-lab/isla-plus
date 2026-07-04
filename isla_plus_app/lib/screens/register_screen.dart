import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../services/api_service.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  String _userType = 'turista';
  bool _loading = false;
  String? _error;

  final _types = [
    {'value': 'turista', 'label': 'Turista', 'emoji': '🌴'},
    {'value': 'residente', 'label': 'Residente', 'emoji': '🏠'},
    {'value': 'negocio', 'label': 'Negocio', 'emoji': '🏪'},
    {'value': 'operador_turistico', 'label': 'Op. Turístico', 'emoji': '⛵'},
    {'value': 'prestador_servicios', 'label': 'Servicios', 'emoji': '🔧'},
  ];

  Future<void> _register() async {
    setState(() { _loading = true; _error = null; });
    try {
      final res = await ApiService.post('/auth/register', {
        'email': _emailCtrl.text.trim(),
        'password': _passCtrl.text,
        'firstName': _nameCtrl.text.trim(),
        'userType': _userType,
      });
      if (res['token'] != null) {
        await ApiService.saveToken(res['token']);
        if (mounted) Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => const HomeScreen()));
      } else {
        setState(() { _error = res['message'] ?? 'Error al registrarse'; });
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
              const SizedBox(height: 20),
              Row(children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.arrow_back_ios, color: Colors.white70)),
                const SizedBox(width: 12),
                const Text('Crear cuenta',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
              ]),
              const SizedBox(height: 32),
              const Text('¿Quién eres?', style: TextStyle(fontSize: 16, color: Colors.white70)),
              const SizedBox(height: 14),
              Wrap(spacing: 8, runSpacing: 8, children: _types.map((t) {
                final selected = _userType == t['value'];
                return GestureDetector(
                  onTap: () => setState(() => _userType = t['value']!),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: selected ? AppColors.tq.withOpacity(0.15) : Colors.white.withOpacity(0.06),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: selected ? AppColors.tq : Colors.white.withOpacity(0.12))),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Text(t['emoji']!, style: const TextStyle(fontSize: 14)),
                      const SizedBox(width: 6),
                      Text(t['label']!, style: TextStyle(fontSize: 12,
                        color: selected ? AppColors.tq : Colors.white54,
                        fontWeight: selected ? FontWeight.w600 : FontWeight.normal)),
                    ]),
                  ),
                );
              }).toList()),
              const SizedBox(height: 24),
              _buildInput(_nameCtrl, 'Nombre', Icons.person_outline),
              const SizedBox(height: 12),
              _buildInput(_emailCtrl, 'Correo electrónico', Icons.email_outlined,
                type: TextInputType.emailAddress),
              const SizedBox(height: 12),
              _buildInput(_passCtrl, 'Contraseña', Icons.lock_outline, obscure: true),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!, style: const TextStyle(color: AppColors.coral, fontSize: 13)),
              ],
              const SizedBox(height: 24),
              SizedBox(width: double.infinity, height: 52,
                child: ElevatedButton(
                  onPressed: _loading ? null : _register,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.tq, foregroundColor: AppColors.dark,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                  child: _loading
                    ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                    : const Text('Crear cuenta →',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                )),
              const SizedBox(height: 40),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _buildInput(TextEditingController ctrl, String hint, IconData icon,
      {bool obscure = false, TextInputType? type}) {
    return TextField(
      controller: ctrl, obscureText: obscure, keyboardType: type,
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