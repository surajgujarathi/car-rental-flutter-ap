import 'package:carbookingapp/models/bokking.dart';
import 'package:carbookingapp/providers/bookingprovider.dart';
import 'package:carbookingapp/providers/carprovider.dart';
import 'package:carbookingapp/screens/confirmationscreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class BookingFormScreen extends StatefulWidget {
  const BookingFormScreen({super.key});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final locationCtrl = TextEditingController();
  DateTime? pickup;
  DateTime? dropoff;

  @override
  Widget build(BuildContext context) {
    final car = Provider.of<CarProvider>(context).selectedCar;

    return Scaffold(
      appBar: AppBar(title: const Text('Booking Form')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              Text(
                'Booking for: ${car?.name ?? 'N/A'}',
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Full Name'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: locationCtrl,
                decoration: const InputDecoration(labelText: 'Pickup Location'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              ListTile(
                title: Text(
                  pickup == null
                      ? 'Select Pickup Date'
                      : DateFormat('yyyy-MM-dd').format(pickup!),
                ),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  pickup = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                  );
                  setState(() {});
                },
              ),
              ListTile(
                title: Text(
                  dropoff == null
                      ? 'Select Dropoff Date'
                      : DateFormat('yyyy-MM-dd').format(dropoff!),
                ),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  dropoff = await showDatePicker(
                    context: context,
                    initialDate: pickup ?? DateTime.now(),
                    firstDate: pickup ?? DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                  );
                  setState(() {});
                },
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate() &&
                      pickup != null &&
                      dropoff != null &&
                      dropoff!.isAfter(pickup!)) {
                    final booking = Booking(
                      customerName: nameCtrl.text,
                      pickupDate: pickup!,
                      dropoffDate: dropoff!,
                      location: locationCtrl.text,
                    );
                    Provider.of<BookingProvider>(
                      context,
                      listen: false,
                    ).setBooking(booking);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ConfirmationScreen(),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Please fill all fields and select valid dates',
                        ),
                      ),
                    );
                  }
                },
                child: const Text('Confirm Booking'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
