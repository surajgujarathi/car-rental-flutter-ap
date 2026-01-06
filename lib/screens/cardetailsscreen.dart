import 'package:carbookingapp/providers/carprovider.dart';
import 'package:carbookingapp/screens/bookingformscreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CarDetailScreen extends StatelessWidget {
  const CarDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final car = Provider.of<CarProvider>(context).selectedCar;

    if (car == null) {
      return const Scaffold(body: Center(child: Text('No car selected')));
    }

    return Scaffold(
      appBar: AppBar(title: Text(car.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              car.imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),
            Text(
              car.name,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            Text(
              'Price: \$${car.pricePerDay}/day',
              style: const TextStyle(fontSize: 20),
            ),
            Text('Specs: ${car.specs}'),
            Text(
              'Status: ${car.available ? 'Available' : 'Not Available'}',
              style: TextStyle(
                color: car.available ? Colors.green : Colors.red,
              ),
            ),
            const Spacer(),
            if (car.available)
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const BookingFormScreen(),
                    ),
                  );
                },
                child: const Text('Book Now'),
              ),
          ],
        ),
      ),
    );
  }
}
