import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:playstation/providers/booking_provider.dart';
import 'package:playstation/screens/booking/booking_success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  final double subtotal;
  final double taxes;
  final Map<String, dynamic> bookingData;

  const CheckoutScreen({
    super.key,
    required this.subtotal,
    required this.taxes,
    required this.bookingData,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String selectedPayment = "Cash";
  bool isLoading = false;

  double get total => widget.subtotal + widget.taxes;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0D21),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    "Checkout",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              _header("Payment Summary"),
              const SizedBox(height: 12),

              _summaryRow("Subtotal", widget.subtotal),
              _summaryRow("Taxes", widget.taxes),
              const Divider(color: Colors.white24),
              _summaryRow("Total", total, isTotal: true),

              const SizedBox(height: 30),

              _header("Payment Method"),
              const SizedBox(height: 15),

              _paymentOption("Cash"),
              _paymentOption("Card"),
              _paymentOption("Online Payment"),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7AA182),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: isLoading ? null : _confirmPayment,
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          "Confirm Payment",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const SizedBox(height: 70),
    );
  }

  void _confirmPayment() async {
    setState(() => isLoading = true);

    final bookingProvider = Provider.of<BookingProvider>(
      context,
      listen: false,
    );

    Map<String, dynamic> payload = {
      ...widget.bookingData,
      "payment_method": selectedPayment,
      "total_price": total,
    };

    bool bookingSuccess = await bookingProvider.createBooking(payload);

    setState(() => isLoading = false);

    if (bookingSuccess) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => BookingSuccessScreen(bookingData: payload),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Booking failed! Try again."),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Widget _header(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _summaryRow(String title, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: isTotal ? Colors.white : Colors.white54,
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            "\$${amount.toStringAsFixed(2)}",
            style: TextStyle(
              color: isTotal ? Colors.white : Colors.white70,
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentOption(String title) {
    bool active = selectedPayment == title;
    return GestureDetector(
      onTap: () => setState(() => selectedPayment = title),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        height: 55,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF7AA182) : const Color(0xFF1A1D33),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: active ? Colors.greenAccent : Colors.white24,
            width: active ? 1.3 : 1,
          ),
        ),
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                color: active ? Colors.white : Colors.white60,
                fontWeight: FontWeight.bold,
              ),
            ),
            Icon(
              active ? Icons.radio_button_on : Icons.radio_button_off,
              color: active ? Colors.white : Colors.white38,
            ),
          ],
        ),
      ),
    );
  }
}
