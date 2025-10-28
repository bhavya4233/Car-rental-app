// lib/providers/car_provider.dart
import 'package:flutter/material.dart';
import '../models/car.dart';

class CarProvider with ChangeNotifier {
  // -----------------------------------------------------------------
  // Private list of cars (demo data)
  // -----------------------------------------------------------------
  final List<Car> _cars = [
    Car(
      id: 'c1',
      name: 'Toyota Camry',
      type: 'Sedan',
      price: 85,
      image: 'assets/images/camry.jpg',
    ),
    Car(
      id: 'c2',
      name: 'Honda Civic',
      type: 'Sedan',
      price: 75,
      image: 'assets/images/civic.jpg',
    ),
    Car(
      id: 'c3',
      name: 'Ford Mustang',
      type: 'Sports',
      price: 150,
      image: 'assets/images/mustang.jpg',
    ),
    Car(
      id: 'c4',
      name: 'Car 1',
      type: 'SUV',
      price: 120,
      image: 'assets/images/car1.jpg',
    ),
    Car(
      id: 'c5',
      name: 'Car 2',
      type: 'Hatchback',
      price: 70,
      image: 'assets/images/car2.jpg',
    ),
    Car(
      id: 'c6',
      name: 'Car 3',
      type: 'Luxury',
      price: 200,
      image: 'assets/images/car3.jpg',
    ),
  ];

  // -----------------------------------------------------------------
  // Public getter
  // -----------------------------------------------------------------
  List<Car> get cars => _cars;

  // -----------------------------------------------------------------
  // Find a car by id – returns `Car?` (nullable)
  // -----------------------------------------------------------------
  Car? getCarById(String id) {
    try {
      return _cars.firstWhere((car) => car.id == id);
    } catch (_) {
      return null;
    }
  }

  // -----------------------------------------------------------------
  // Optional: add a new car (if you ever need it)
  // -----------------------------------------------------------------
  void addCar(Car car) {
    _cars.add(car);
    notifyListeners();
  }
}