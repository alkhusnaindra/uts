import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart';
import 'pages/menu1_page.dart';
import 'pages/menu2_page.dart';
import 'pages/menu3_page.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter',
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/menu1': (context) => const Menu1Page(),
        '/menu2': (context) => const Menu2Page(),
        '/menu3': (context) => const Menu3Page(),
      },
    );
  }
}