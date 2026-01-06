import 'package:flutter/material.dart';
import '../models/car.dart';

class CarProvider with ChangeNotifier {
  final List<Car> _cars = [
    Car(
      id: 1,
      name: 'Maruti-Suzuki',
      imageUrl:
          'https://images.autox.com/uploads/2025/04/1744893190526-0gem-Maruti-Suzuki-Dzire-Splendid-Silver.webp',
      pricePerDay: 50.0,
      specs: 'Automatic | 5 seats | Petrol',
      available: true,
    ),
    Car(
      id: 2,
      name: 'Harrier',
      imageUrl:
          'https://imgd.aeplcdn.com/642x361/n/cw/ec/143173/tata-harrier-facelift-left-front-three-quarter0.jpeg?isig=0&q=80',
      pricePerDay: 45.0,
      specs: 'Manual | 5 seats | Hybrid',
      available: true,
    ),
    Car(
      id: 3,
      name: 'Ford Mustang',
      imageUrl:
          'https://imgd.aeplcdn.com/664x374/cw/ec/23766/Ford-Mustang-Exterior-126883.jpg?wm=0&q=80',
      pricePerDay: 120.0,
      specs: 'Automatic | 4 seats | Petrol',
      available: false,
    ),
  ];

  List<Car> get cars => _cars;

  Car? _selectedCar;
  Car? get selectedCar => _selectedCar;

  void selectCar(Car car) {
    _selectedCar = car;
    notifyListeners();
  }
}
