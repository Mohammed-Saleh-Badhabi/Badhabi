import 'package:flutter/material.dart';
import 'package:playstation/screens/home/main_navigation.dart';

class BookingSuccessScreen extends StatelessWidget {
  final Map<String, dynamic> bookingData;

  const BookingSuccessScreen({super.key, required this.bookingData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0D21),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: GestureDetector(
                  onTap: () => _goHome(context),
                  child: const Icon(Icons.close, color: Colors.white),
                ),
              ),

              const SizedBox(height: 20),

              const CircleAvatar(
                radius: 35,
                backgroundColor: Color(0xFF1A1D33),
                child: Icon(
                  Icons.check_circle,
                  size: 50,
                  color: Colors.lightGreenAccent,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Your booking is confirmed!",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),

              const Text(
                "You'll receive an email with all the details of your booking. We're excited to welcome you!",
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 13,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1D33),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _summaryItem(
                      Icons.location_on_outlined,
                      "Venue",
                      bookingData["venue"] ?? "PlayStation Lounge",
                    ),

                    const SizedBox(height: 15),

                    _summaryItem(
                      Icons.meeting_room_outlined,
                      "Room Type",
                      bookingData["room_name"] ?? "--",
                    ),

                    const SizedBox(height: 15),

                    _summaryItem(
                      Icons.group_outlined,
                      "Guests",
                      "${bookingData['guests'] ?? 2} Guests",
                    ),

                    const SizedBox(height: 15),

                    _summaryItem(
                      Icons.calendar_today_outlined,
                      "Date",
                      bookingData["date"] ?? "--",
                    ),

                    const SizedBox(height: 15),

                    _summaryItem(
                      Icons.timer_outlined,
                      "Duration",
                      "${bookingData['hours']} Hours",
                    ),

                    const SizedBox(height: 15),

                    _summaryItem(
                      Icons.attach_money_outlined,
                      "Total",
                      "\$${bookingData['price']}",
                    ),
                  ],
                ),
              ),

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
                  onPressed: () => _goHome(context),
                  child: const Text(
                    "View Bookings",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }

  void _goHome(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const MainNavigation()),
      (route) => false,
    );
  }

  Widget _summaryItem(IconData icon, String title, String detail) {
    return Row(
      children: [
        Icon(icon, color: Colors.lightGreenAccent, size: 24),
        const SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(color: Colors.white60, fontSize: 12),
            ),
            Text(
              detail,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
