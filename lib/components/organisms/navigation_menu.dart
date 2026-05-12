import 'package:flutter/material.dart';
// import '../atoms/custom_button.dart';
import '../atoms/custom_text.dart';
import '../../main.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  static const List<Map<String, dynamic>> _apps = [
    {
      'titulo': 'App 1 — Pagos de Servicios Básicos',
      'subtitulo': 'Agua · Luz · Internet · TV · Otros',
      'ruta': '/app1/form',
      'icono': Icons.receipt_long,
      'color': AppColors.primary,
    },
    {
      'titulo': 'App 2 — Factura de Choferes',
      'subtitulo': 'Nómina semanal · 5 choferes · 6 días',
      'ruta': '/app2/form',
      'icono': Icons.directions_bus,
      'color': AppColors.accent,
    },
    {
      'titulo': 'App 3 — Comida Rápida',
      'subtitulo': 'Hamburguesa · Salchipapa · Hot Dog',
      'ruta': '/comida',
      'icono': Icons.fastfood,
      'color': App3Colors.primary,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: _apps.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final app = _apps[index];
        return Card(
          elevation: 3,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () =>
                Navigator.pushNamed(context, app['ruta'] as String),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: (app['color'] as Color).withOpacity(0.12),
                    child: Icon(
                      app['icono'] as IconData,
                      color: app['color'] as Color,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: app['titulo'] as String,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: app['color'] as Color,
                        ),
                        const SizedBox(height: 4),
                        CustomText(
                          text: app['subtitulo'] as String,
                          fontSize: 12,
                          color: AppColors.texto,
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: app['color'] as Color,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
