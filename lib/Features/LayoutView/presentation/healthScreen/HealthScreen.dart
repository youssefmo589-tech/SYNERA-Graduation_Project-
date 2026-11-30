import 'package:flutter/material.dart';

class Healthscreen extends StatefulWidget {
  const Healthscreen({super.key});

  @override
  State<Healthscreen> createState() => _HealthscreenState();
}

class _HealthscreenState extends State<Healthscreen> {
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Health Screen", style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
