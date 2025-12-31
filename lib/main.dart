import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/booking_provider.dart';
import 'screens/movie_list_screen.dart';

/// Main entry point of the application
void main() {
  runApp(const MyApp());
}

/// Root widget of the application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // Provide the BookingProvider to all child widgets
      create: (_) => BookingProvider(),
      child: MaterialApp(
        title: 'Movie Booking App',
        debugShowCheckedModeBanner: false,
      theme: ThemeData(
          // Primary color scheme
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.light,
          ),
          // Use Material 3 design
          useMaterial3: true,
          // App bar theme
          appBarTheme: const AppBarTheme(
            centerTitle: false,
            elevation: 0,
          ),
          // Card theme
          cardTheme: CardThemeData(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          // Button theme
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        // Home screen is the movie list
        home: const MovieListScreen(),
      ),
    );
  }
}
