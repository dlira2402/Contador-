import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Counter app',
      themeMode: ThemeMode.dark, 
      darkTheme: ThemeData.dark(), 
      home: const Home_screen(),
    );
  }
}
