import 'package:flutter/material.dart';
import 'package:playstation/providers/booking_provider.dart';
import 'package:provider/provider.dart';

import 'package:playstation/providers/auth_provider.dart';
import 'package:playstation/providers/room_provider.dart';
import 'package:playstation/screens/auth/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => BookingProvider()),
        ChangeNotifierProvider(create: (_) => RoomProvider()..fetchRooms()),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginScreen(),
      ),
    );
  }
}