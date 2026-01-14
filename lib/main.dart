import 'package:rickandmorty/helper/routers/app_router.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(rickandmortyApp(approuter: AppRouter()));
}

class rickandmortyApp extends StatelessWidget {
  final AppRouter approuter;

  const rickandmortyApp({super.key, required this.approuter});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: approuter.generateRoute,
    );
  }
}
