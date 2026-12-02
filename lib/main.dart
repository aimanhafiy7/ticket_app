import 'package:flutter/material.dart';
import 'package:ticket_app/screens/bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ticket App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const BottomBar(),
    );
  }
}