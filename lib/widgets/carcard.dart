import 'package:carbookingapp/providers/carprovider.dart';
import 'package:carbookingapp/screens/cardetailsscreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/car.dart';

class CarCard extends StatelessWidget {
  final Car car;

  const CarCard({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: () {
          Provider.of<CarProvider>(context, listen: false).selectCar(car);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CarDetailScreen()),
          );
        },
        child: Row(
          children: [
            Image.network(
              car.imageUrl,
              width: 120,
              height: 120,
              fit: BoxFit.fill,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      car.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(car.specs),
                    Text(
                      '\$${car.pricePerDay}/day',
                      style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      car.available ? 'Available' : 'Not Available',
                      style: TextStyle(
                        color: car.available ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
