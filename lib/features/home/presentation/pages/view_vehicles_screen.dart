import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class _DummyVehicle {
  final String name;
  final String type;
  final int wheels;
  final String price;
  final IconData icon;
  final Color color;

  const _DummyVehicle({
    required this.name,
    required this.type,
    required this.wheels,
    required this.price,
    required this.icon,
    required this.color,
  });
}

const _dummyVehicles = [
  _DummyVehicle(
    name: 'Royal Enfield Classic',
    type: 'Bike',
    wheels: 2,
    price: '₹450 / day',
    icon: Icons.two_wheeler,
    color: Colors.deepOrange,
  ),
  _DummyVehicle(
    name: 'Activa 6G',
    type: 'Scooter',
    wheels: 2,
    price: '₹300 / day',
    icon: Icons.electric_scooter,
    color: Colors.teal,
  ),
  _DummyVehicle(
    name: 'Maruti Swift',
    type: 'Hatchback',
    wheels: 4,
    price: '₹1200 / day',
    icon: Icons.directions_car,
    color: AppColors.primary,
  ),
  _DummyVehicle(
    name: 'Hyundai Creta',
    type: 'SUV',
    wheels: 4,
    price: '₹2200 / day',
    icon: Icons.directions_car_filled,
    color: Colors.purple,
  ),
  _DummyVehicle(
    name: 'Toyota Innova',
    type: 'MPV',
    wheels: 4,
    price: '₹2800 / day',
    icon: Icons.airport_shuttle,
    color: Colors.indigo,
  ),
  _DummyVehicle(
    name: 'Tata Ace',
    type: 'Truck',
    wheels: 6,
    price: '₹3500 / day',
    icon: Icons.local_shipping,
    color: Colors.brown,
  ),
];

class ViewVehiclesScreen extends StatelessWidget {
  const ViewVehiclesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Vehicles'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _dummyVehicles.length,
        itemBuilder: (context, index) {
          final vehicle = _dummyVehicles[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: vehicle.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(vehicle.icon, color: vehicle.color, size: 32),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        vehicle.name,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${vehicle.type} • ${vehicle.wheels} Wheels',
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                Text(
                  vehicle.price,
                  style: TextStyle(
                    color: vehicle.color,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
