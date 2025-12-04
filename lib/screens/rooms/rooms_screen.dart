import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:playstation/providers/room_provider.dart';
import 'package:playstation/screens/rooms/room_details_screen.dart';

class RoomsScreen extends StatefulWidget {
  const RoomsScreen({super.key});

  @override
  State<RoomsScreen> createState() => _RoomsScreenState();
}

class _RoomsScreenState extends State<RoomsScreen> {
  int selectedTab = 0; // 0 = Grid, 1 = List

  @override
  void initState() {
    super.initState();
    Provider.of<RoomProvider>(context, listen: false).fetchRooms();
  }

  @override
  Widget build(BuildContext context) {
    final roomProvider = Provider.of<RoomProvider>(context);
    final rooms = roomProvider.rooms;
    final loading = roomProvider.loading;

    return Scaffold(
      backgroundColor: const Color(0xFF0B0D21),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back Button + Title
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
                    "Rooms",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Tabs
              Row(
                children: [
                  _buildTab("Grid", 0),
                  const SizedBox(width: 20),
                  _buildTab("List", 1),
                ],
              ),
              const SizedBox(height: 10),

              // Underline Animation
              AnimatedAlign(
                alignment: selectedTab == 0
                    ? Alignment.centerLeft
                    : Alignment.center,
                duration: const Duration(milliseconds: 200),
                child: Container(
                  width: 50,
                  height: 3,
                  color: Colors.lightGreenAccent,
                ),
              ),

              const SizedBox(height: 20),

              // Loading Indicator
              if (loading)
                const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(
                      color: Colors.lightGreenAccent,
                    ),
                  ),
                )
              // Show data
              else if (rooms.isEmpty)
                const Expanded(
                  child: Center(
                    child: Text(
                      "No Rooms Found",
                      style: TextStyle(color: Colors.white54),
                    ),
                  ),
                )
              else if (selectedTab == 0)
                _gridView(rooms)
              else
                _listView(rooms),
            ],
          ),
        ),
      ),
    );
  }

  // GRID VIEW
  Widget _gridView(List rooms) {
    return Expanded(
      child: GridView.builder(
        itemCount: rooms.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: .75,
        ),
        itemBuilder: (context, index) {
          final room = rooms[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RoomDetailsScreen(roomData: room),
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          room["image"],
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              Container(color: Colors.grey),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: _statusChip(room["status"] ?? "Available"),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  room["name"],
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "\$${room["price"]} /hour",
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // LIST VIEW
  Widget _listView(List rooms) {
    return Expanded(
      child: ListView.builder(
        itemCount: rooms.length,
        itemBuilder: (context, index) {
          final room = rooms[index];
          return ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RoomDetailsScreen(roomData: room),
                ),
              );
            },
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                room["image"],
                width: 60,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    Container(width: 60, color: Colors.grey),
              ),
            ),
            title: Text(
              room["name"],
              style: const TextStyle(color: Colors.white),
            ),
            subtitle: Text(
              "\$${room["price"]} /hour",
              style: const TextStyle(color: Colors.white70),
            ),
            trailing: _statusChip(room["status"] ?? "Available"),
          );
        },
      ),
    );
  }

  Widget _statusChip(String status) {
    bool available = status.toLowerCase() == "available";
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: available ? Colors.green : Colors.redAccent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }

  Widget _buildTab(String title, int index) {
    return GestureDetector(
      onTap: () => setState(() => selectedTab = index),
      child: Text(
        title,
        style: TextStyle(
          color: selectedTab == index
              ? Colors.lightGreenAccent
              : Colors.white54,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
