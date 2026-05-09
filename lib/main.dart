import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'providers/game_provider.dart';
import 'views/home/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GameProvider()),
      ],
      child: const MyBuddyApp(),
    ),
  );
}

class MyBuddyApp extends StatelessWidget {
  const MyBuddyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyBuddy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Menggunakan font Quicksand agar ramah anak
        textTheme: GoogleFonts.quicksandTextTheme(Theme.of(context).textTheme),
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}