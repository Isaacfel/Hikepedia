import 'package:flutter/material.dart'; // Standard Dart UI widget
import 'screens/home_screen.dart'; // Custom Home Screen

void main() {
  runApp(const HikeipediaApp()); //Attaches widget to screen
}
// Root of the app, is stateless, does not change
class HikeipediaApp extends StatelessWidget {
  const HikeipediaApp({super.key}); // Default constructor for stateless widget

  @override
  Widget build(BuildContext context) { // Describes how the widget looks like
    return MaterialApp(
      title: 'Hikeipedia',
      debugShowCheckedModeBanner: false, // Hides red debug banner
      // Below is the app cosmetic changes
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF2D2D2D),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2D2D2D),
          elevation: 0,
          titleTextStyle: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        colorScheme: const ColorScheme.dark(
          primary: Colors.cyan,
          secondary: Colors.white,
        ),
      ),
      home: const HomeScreen(), // Launches home screen immediately
    );
  }
}