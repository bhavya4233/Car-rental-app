import 'package:flutter/material.dart';
import 'car.dart';

class Booking {
  final String id; // Unique identifier for the booking
  final Car car; // Reference to the booked car
  final String userId; // ID of the user making the booking
  final DateTime startDate; // Booking start date
  final DateTime endDate; // Booking end date
  final String pickupLocation; // Pickup location for the car
  final double totalPrice; // Total price for the booking
  final String status; // e.g., "confirmed", "pending", "cancelled"
  final DateTime createdAt; // Timestamp of booking creation
  final String? paymentId; // Optional payment transaction ID

  Booking({
    required this.id,
    required this.car,
    required this.userId,
    required this.startDate,
    required this.endDate,
    required this.pickupLocation,
    required this.totalPrice,
    this.status = 'pending', // Default status
    required this.createdAt,
    this.paymentId,
  });

  // Calculate total price based on rental duration and car price per day
  factory Booking.create({
    required String id,
    required Car car,
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
    required String pickupLocation,
    String? paymentId,
  }) {
    final duration = endDate.difference(startDate).inDays + 1; // Include end date
    final totalPrice = car.price * duration;
    return Booking(
      id: id,
      car: car,
      userId: userId,
      startDate: startDate,
      endDate: endDate,
      pickupLocation: pickupLocation,
      totalPrice: totalPrice,
      createdAt: DateTime.now(),
      paymentId: paymentId,
    );
  }

  // Convert Booking to JSON for API/storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'carId': car.id,
      'userId': userId,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'pickupLocation': pickupLocation,
      'totalPrice': totalPrice,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      'paymentId': paymentId,
    };
  }

  // Create Booking from JSON
  factory Booking.fromJson(Map<String, dynamic> json, Car car) {
    return Booking(
      id: json['id'],
      car: car,
      userId: json['userId'],
      startDate: DateTime.parse(json['startDate']),
      endDate: DateTime.parse(json['endDate']),
      pickupLocation: json['pickupLocation'],
      totalPrice: json['totalPrice'].toDouble(),
      status: json['status'],
      createdAt: DateTime.parse(json['createdAt']),
      paymentId: json['paymentId'],
    );
  }
}