// lib/screens/payment_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import '../models/car.dart';
import 'booking_confirmation_screen.dart';

class PaymentScreen extends StatefulWidget {
  final Car car;
  const PaymentScreen({super.key, required this.car});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';
  bool isCvvFocused = false;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: SafeArea(
        child: Column(
          children: [
            // ----- Card preview -----
            CreditCardWidget(
              cardNumber: cardNumber,
              expiryDate: expiryDate,
              cardHolderName: cardHolderName,
              cvvCode: cvvCode,
              showBackView: isCvvFocused,
              onCreditCardWidgetChange: (brand) {},
            ),

            // ----- Input form (NO decoration parameters) -----
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: CreditCardForm(
                  formKey: _formKey,
                  obscureCvv: true,
                  obscureNumber: false,
                  cardNumber: cardNumber,
                  cvvCode: cvvCode,
                  expiryDate: expiryDate,
                  cardHolderName: cardHolderName,

                  // These are REMOVED – they are not required
                  // cardNumberDecoration: ...
                  // expiryDateDecoration: ...
                  // cvvCodeDecoration: ...
                  // cardHolderDecoration: ...

                  onCreditCardModelChange: (model) {
                    setState(() {
                      cardNumber = model.cardNumber;
                      expiryDate = model.expiryDate;
                      cardHolderName = model.cardHolderName;
                      cvvCode = model.cvvCode;
                      isCvvFocused = model.isCvvFocused;
                    });
                  },
                ),
              ),
            ),

            // ----- Confirm button -----
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const BookingConfirmationScreen(),
                        ),
                      );
                    }
                  },
                  child: const Text('Confirm Payment'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}