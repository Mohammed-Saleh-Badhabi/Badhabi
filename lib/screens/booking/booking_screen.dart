import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:playstation/screens/booking/checkout_screen.dart';

class BookingScreen extends StatefulWidget {
  final Map<String, dynamic> roomData;
  const BookingScreen({super.key, required this.roomData});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime selectedDate = DateTime.now();
  String? selectedTime;
  int? selectedHours;

  List<String> times = [
    "10:00 AM",
    "11:00 AM",
    "12:00 PM",
  ]; // TODO: From API Later
  List<int> hoursList = [1, 2, 3]; // TODO: From API Later

  double get totalPrice {
    if (selectedHours == null) return widget.roomData["price"] * 1.0;
    return widget.roomData["price"] * selectedHours!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0D21),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
                  const SizedBox(width: 16),
                  const Text(
                    "Book a Lounge",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              const Text(
                "Select Date",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              _buildCalendar(),

              const SizedBox(height: 25),

              const Text(
                "Select Time",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              _buildTimeSelector(),

              const SizedBox(height: 25),

              const Text(
                "Duration",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              _buildHoursSelector(),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Total Price",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  Text(
                    "\$${totalPrice.toStringAsFixed(0)}",
                    style: const TextStyle(
                      color: Colors.lightGreenAccent,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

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
                  onPressed: (selectedTime != null && selectedHours != null)
                      ? _goToCheckout
                      : null,
                  child: const Text(
                    "Book Now",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _goToCheckout() {
    String formattedDate = DateFormat('yyyy-MM-dd').format(selectedDate);

    Map<String, dynamic> bookingData = {
      "room_id": widget.roomData["id"],
      "room_name": widget.roomData["name"],
      "date": formattedDate,
      "time": selectedTime,
      "hours": selectedHours,
      "price": totalPrice,
    };

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CheckoutScreen(
          subtotal: totalPrice,
          taxes: totalPrice * 0.05,
          bookingData: bookingData,
        ),
      ),
    );
  }

  Widget _buildCalendar() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1D33),
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.all(10),
      child: CalendarDatePicker(
        initialDate: selectedDate,
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(const Duration(days: 365)),
        onDateChanged: (date) => setState(() => selectedDate = date),
      ),
    );
  }

  Widget _buildTimeSelector() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: times.map((time) {
        bool active = selectedTime == time;
        return _selectionChip(
          active,
          label: time,
          onTap: () => setState(() => selectedTime = time),
        );
      }).toList(),
    );
  }

  Widget _buildHoursSelector() {
    return Wrap(
      spacing: 12,
      children: hoursList.map((h) {
        bool active = selectedHours == h;
        return _selectionChip(
          active,
          label: "$h hours",
          onTap: () => setState(() => selectedHours = h),
        );
      }).toList(),
    );
  }

  Widget _selectionChip(
    bool active, {
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? const Color(0xFF7AA182) : const Color(0xFF1A1D33),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.white : Colors.white60,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
