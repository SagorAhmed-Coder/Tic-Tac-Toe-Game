import 'package:flutter/material.dart';
import 'package:tic_tac_toe_flutter_game/pages/home_page.dart';
import 'package:tic_tac_toe_flutter_game/pages/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'my first flutter game',
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
