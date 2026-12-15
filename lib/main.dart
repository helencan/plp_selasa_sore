
import 'package:flutter/material.dart';
import 'routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portofolio - Helen Can',

      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Sans-Serif',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF64FFDA),
        ),
      ),

      initialRoute: '/',
      onGenerateRoute: Routes.generateRoute,
    );
  }
}
