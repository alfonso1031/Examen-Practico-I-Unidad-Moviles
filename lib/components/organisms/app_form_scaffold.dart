import 'package:flutter/material.dart';
import '../../main.dart';

class AppFormScaffold extends StatelessWidget {
  final String titulo;
  final List<Widget> children;
  final List<Widget>? actions;
  final Color? appBarColor;
  final Color? scaffoldColor;

  const AppFormScaffold({
    super.key,
    required this.titulo,
    required this.children,
    this.actions,
    this.appBarColor,
    this.scaffoldColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor ?? AppColors.background,
      appBar: AppBar(
        backgroundColor: appBarColor ?? AppColors.primary,
        title: Text(
          titulo,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: actions,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    );
  }
}
