// lib/models/car.dart
class Car {
  final String id;          // <-- NEW
  final String name;
  final String type;
  final double price;
  final String image;

  const Car({
    required this.id,
    required this.name,
    required this.type,
    required this.price,
    required this.image,
  });

  // Optional: copyWith for immutable updates
  Car copyWith({
    String? id,
    String? name,
    String? type,
    double? price,
    String? image,
  }) {
    return Car(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      price: price ?? this.price,
      image: image ?? this.image,
    );
  }
}