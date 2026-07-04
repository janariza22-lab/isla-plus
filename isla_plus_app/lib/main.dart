import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');
  runApp(IslaApp(loggedIn: token != null));
}

class IslaApp extends StatelessWidget {
  final bool loggedIn;
  const IslaApp({super.key, required this.loggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ISLA+',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: loggedIn ? const HomeScreen() : const LoginScreen(),
    );
  }
}
