// lib/screens/ar_view_screen.dart
import 'package:flutter/material.dart';
import '../models/car.dart';
import '../widgets/ar_view.dart';

class ARViewScreen extends StatelessWidget {
  final Car car;
  const ARViewScreen({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AR View - ${car.name}')),
      body: ARView(modelPath: 'assets/models/${car.id}.gltf'), // e.g., c1.gltf
    );
  }
}