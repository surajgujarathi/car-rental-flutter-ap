import 'package:carbookingapp/models/bokking.dart';
import 'package:flutter/material.dart';

class BookingProvider with ChangeNotifier {
  Booking? _booking;
  Booking? get booking => _booking;

  void setBooking(Booking booking) {
    _booking = booking;
    notifyListeners();
  }

  void clearBooking() {
    _booking = null;
    notifyListeners();
  }
}
