import 'package:flutter/material.dart';
import 'package:playstation/screens/booking/booking_screen.dart';

class RoomDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> roomData;

  const RoomDetailsScreen({super.key, required this.roomData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0D21),
      body: SafeArea(
        child: Column(
          children: [
            // ======= Top Image with Back Button =======
            Stack(
              children: [
                SizedBox(
                  height: 220,
                  width: double.infinity,
                  child: FadeInImage.assetNetwork(
                    placeholder: 'assets/images/placeholder.png',
                    image: roomData["image"],
                    fit: BoxFit.cover,
                    imageErrorBuilder: (_, __, ___) => Container(
                      color: Colors.grey,
                      width: double.infinity,
                      height: 220,
                      child: const Icon(Icons.error, color: Colors.white),
                    ),
                  ),
                ),

                // Back Button
                Positioned(
                  top: 12,
                  left: 12,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.black54,
                      child: Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),

            // ======= Body of Page =======
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      roomData["name"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Description
                    Text(
                      roomData["description"] ?? "No description available.",
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Features Section
                    const Text(
                      "Features",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),

                    _featureRow("Screen Size", roomData["screen_size"] ?? "--"),
                    const Divider(color: Colors.white24),
                    _featureRow("Drinks", roomData["drinks"] ?? "----"),
                    const Divider(color: Colors.white24),
                    const SizedBox(height: 25),

                    // Book Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7AA182),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BookingScreen(roomData: roomData),
                            ),
                          );
                        },
                        child: const Text(
                          "Book Now",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Price
                    const Text(
                      "Price",
                      style: TextStyle(color: Colors.white54),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "\$${roomData["price"]} /hour",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Feature row builder
  Widget _featureRow(String title, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          Text(
            value.toString(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
