// lib/screens/booking_screen.dart
import 'package:flutter/material.dart';
import '../models/car.dart';
import 'payment_screen.dart';

class BookingScreen extends StatefulWidget {
  final Car car;
  const BookingScreen({super.key, required this.car});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _dateCtrl = TextEditingController();
  final _daysCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _dateCtrl.dispose();
    _daysCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book ${widget.car.name}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (v) =>
                    v?.isEmpty ?? true ? 'Please enter your name' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _dateCtrl,
                decoration:
                    const InputDecoration(labelText: 'Rental Date (MM/DD)'),
                keyboardType: TextInputType.datetime,
                validator: (v) =>
                    v?.isEmpty ?? true ? 'Please enter a rental date' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _daysCtrl,
                decoration:
                    const InputDecoration(labelText: 'Duration (days)'),
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v?.isEmpty ?? true) return 'Please enter duration';
                  if (int.tryParse(v!) == null) return 'Must be a number';
                  return null;
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Go to payment
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PaymentScreen(car: widget.car),
                        ),
                      );
                    }
                  },
                  child: const Text('Proceed to Payment'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}