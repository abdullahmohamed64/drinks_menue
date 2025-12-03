import 'package:drinks_menue_animation/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const DrinksMenueAnimationApp());
}

class DrinksMenueAnimationApp extends StatelessWidget {
  const DrinksMenueAnimationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Drinks Menu Animation',
      theme: ThemeData(
        fontFamily: "Rubic",
      
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const DrinksHome(),
    );
  }
}

