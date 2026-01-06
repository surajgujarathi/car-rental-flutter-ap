import 'package:carbookingapp/providers/carprovider.dart';
import 'package:carbookingapp/widgets/carcard.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CarListScreen extends StatelessWidget {
  const CarListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final carProvider = Provider.of<CarProvider>(context);
    final cars = carProvider.cars;

    return Scaffold(
      appBar: AppBar(title: const Text('Available Cars')),
      body: ListView.builder(
        itemCount: cars.length,
        itemBuilder: (_, index) {
          return CarCard(car: cars[index]);
        },
      ),
    );
  }
}
