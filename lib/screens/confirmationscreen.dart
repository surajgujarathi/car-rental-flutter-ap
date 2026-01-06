import 'package:carbookingapp/providers/bookingprovider.dart';
import 'package:carbookingapp/providers/carprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final booking = Provider.of<BookingProvider>(context).booking;
    final car = Provider.of<CarProvider>(context).selectedCar;

    if (booking == null || car == null) {
      return const Scaffold(body: Center(child: Text('No booking data')));
    }

    final totalPrice = booking.days * car.pricePerDay;

    return Scaffold(
      appBar: AppBar(title: const Text('Booking Confirmed')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Thank you for your booking!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text('Car: ${car.name}', style: const TextStyle(fontSize: 18)),
            Text('Customer: ${booking.customerName}'),
            Text('Location: ${booking.location}'),
            Text(
              'Pickup: ${DateFormat('yyyy-MM-dd').format(booking.pickupDate)}',
            ),
            Text(
              'Dropoff: ${DateFormat('yyyy-MM-dd').format(booking.dropoffDate)}',
            ),
            Text('Duration: ${booking.days} days'),
            Text(
              'Total Price: \$${totalPrice.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Provider.of<BookingProvider>(
                  context,
                  listen: false,
                ).clearBooking();
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
