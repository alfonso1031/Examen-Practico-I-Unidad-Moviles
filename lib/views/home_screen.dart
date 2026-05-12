import 'package:flutter/material.dart';
import '../main.dart';
import '../components/atoms/custom_text.dart';
import '../components/organisms/navigation_menu.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        centerTitle: true,
        title: const Text(
          'Tarea 1.2 — Menú Principal',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            CustomText(
              text: 'Selecciona una aplicación',
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
            const SizedBox(height: 8),
            CustomText(
              text: 'Atomic Design · MVC · Flutter',
              fontSize: 13,
              color: AppColors.accent,
            ),
            const SizedBox(height: 24),
            const Expanded(child: NavigationMenu()),
          ],
        ),
      ),
    );
  }
}
