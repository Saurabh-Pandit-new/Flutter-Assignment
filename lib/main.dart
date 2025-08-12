import 'package:assignment_task/home_screen.dart';
import 'package:flutter/material.dart';
import 'first_screen.dart';
import 'second_screen.dart'; // create later

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (context) => const FirstScreen(),
        '/second': (context) => const SecondScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
