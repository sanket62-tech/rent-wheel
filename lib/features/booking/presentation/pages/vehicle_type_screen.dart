import 'package:flutter/material.dart';

class VehicleTypeScreen extends StatelessWidget {
  const VehicleTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose Vehicle Type')),
      body: const Center(child: Text('Step 3 of 5 - Vehicle Type Screen')),
    );
  }
}
