import 'package:flutter/material.dart';
import 'views/splash_screen.dart';
import 'views/home_screen.dart';
import 'views/app3/vista_comida_rapida.dart';
import 'views/app3/vista_nota_venta_comida.dart';

void main() {
  runApp(const MyApp());
}

class AppColors {
  static const Color primary = Color(0xFF1A237E);
  static const Color accent = Color(0xFF42A5F5);
  static const Color background = Color(0xFFF5F5F5);
  static const Color texto = Color(0xFF212121);
}

class App3Colors {
  static const Color primary = Color(0xFFD32F2F);
  static const Color accent = Color(0xFFFFC107);
  static const Color background = Color(0xFFFFFDE7);
  static const Color texto = Color(0xFF212121);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Examen Practico I Unidad',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
        useMaterial3: true,
      ),
      initialRoute: '/comida',
      routes: {
        '/splash':         (context) => const SplashScreen(),
        '/home':           (context) => const HomeScreen(),
        '/comida':         (context) => const VistaComidaRapida(),
        '/notaVentaComida':(context) => const VistaNotaVentaComida(),
      },
    );
  }
}
