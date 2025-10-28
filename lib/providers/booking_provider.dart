// File: lib/providers/booking_provider.dart
import 'package:flutter/material.dart';
import '../models/booking.dart';
import '../models/car.dart';

class BookingProvider with ChangeNotifier {
  List<Booking> _bookings = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Booking> get bookings => _bookings;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> createBooking({
    required Car car,
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
    required String pickupLocation,
    String? paymentId,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final booking = Booking.create(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        car: car,
        userId: userId,
        startDate: startDate,
        endDate: endDate,
        pickupLocation: pickupLocation,
        paymentId: paymentId,
      );
      _bookings.add(booking);
    } catch (e) {
      _errorMessage = 'Error creating booking: $e';
      _isLoading = false;
      notifyListeners();
      return;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchBookings(String userId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _bookings = [
        Booking(
          id: '1',
          car: Car(
            id: '1',
            name: 'Toyota Camry',
            price: 30.0,
            image: 'assets/images/camry.jpg',
            type: 'Sedan',
          ),
          userId: userId,
          startDate: DateTime.now(),
          endDate: DateTime.now().add(const Duration(days: 2)),
          pickupLocation: 'Downtown',
          totalPrice: 60.0,
          status: 'confirmed',
          createdAt: DateTime.now(),
        ),
      ];
    } catch (e) {
      _errorMessage = 'Error fetching bookings: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  void updateBookingStatus(String bookingId, String status) {
    final index = _bookings.indexWhere((booking) => booking.id == bookingId);
    if (index != -1) {
      _bookings[index] = Booking(
        id: _bookings[index].id,
        car: _bookings[index].car,
        userId: _bookings[index].userId,
        startDate: _bookings[index].startDate,
        endDate: _bookings[index].endDate,
        pickupLocation: _bookings[index].pickupLocation,
        totalPrice: _bookings[index].totalPrice,
        status: status,
        createdAt: _bookings[index].createdAt,
        paymentId: _bookings[index].paymentId,
      );
      notifyListeners();
    }
  }
}
