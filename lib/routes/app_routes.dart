import 'package:flutter/material.dart';
import '../screens/movie_list_screen.dart';
import '../screens/movie_detail_screen.dart';
import '../screens/seat_selection_screen.dart';
import '../screens/checkout_screen.dart';
import '../screens/confirmation_screen.dart';
import '../models/movie.dart';

class AppRoutes {
  AppRoutes._();
  
  static const String movieList = '/';
  static const String movieDetail = '/movie-detail';
  static const String seatSelection = '/seat-selection';
  static const String checkout = '/checkout';
  static const String confirmation = '/confirmation';
}

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.movieList:
        return MaterialPageRoute(
          builder: (_) => const MovieListScreen(),
        );
      
      case AppRoutes.movieDetail:
        final movie = settings.arguments;
        if (movie == null || movie is! Movie) {
          return MaterialPageRoute(
            builder: (_) => const Scaffold(
              body: Center(
                child: Text('Movie not found'),
              ),
            ),
          );
        }
        return MaterialPageRoute(
          builder: (_) => MovieDetailScreen(movie: movie),
        );
      
      case AppRoutes.seatSelection:
        return MaterialPageRoute(
          builder: (_) => const SeatSelectionScreen(),
        );
      
      case AppRoutes.checkout:
        return MaterialPageRoute(
          builder: (_) => const CheckoutScreen(),
        );
      
      case AppRoutes.confirmation:
        return MaterialPageRoute(
          builder: (_) => const ConfirmationScreen(),
        );
      
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Route not found'),
            ),
          ),
        );
    }
  }
}

