import 'package:flutter/material.dart';
import 'package:taskflow/home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext contex) {
    return MaterialApp(debugShowCheckedModeBanner: false,home: HomeScreen(),);
  }
}
