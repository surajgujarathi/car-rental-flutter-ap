class Booking {
  final String customerName;
  final DateTime pickupDate;
  final DateTime dropoffDate;
  final String location;

  Booking({
    required this.customerName,
    required this.pickupDate,
    required this.dropoffDate,
    required this.location,
  });

  int get days => dropoffDate.difference(pickupDate).inDays + 1;
}
