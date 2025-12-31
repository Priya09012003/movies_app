import 'movie.dart';
import 'seat.dart';

/// Booking model class to represent a completed booking
/// This stores all the information about a user's booking
class Booking {
  // Unique booking ID generated after payment
  final String bookingId;
  
  // The movie that was booked
  final Movie movie;
  
  // List of seats selected by the user
  final List<Seat> selectedSeats;
  
  // Total price for the booking
  final double totalPrice;
  
  // Date and time when the booking was made
  final DateTime bookingDate;
  
  // Show time for the movie
  final String showTime;
  
  // Constructor to create a Booking object
  Booking({
    required this.bookingId,
    required this.movie,
    required this.selectedSeats,
    required this.totalPrice,
    required this.bookingDate,
    required this.showTime,
  });
  
  /// Create a Booking object from JSON data
  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      bookingId: json['bookingId'] ?? '',
      movie: Movie.fromJson(json['movie']),
      selectedSeats: (json['selectedSeats'] as List?)
              ?.map((seat) => Seat.fromJson(seat))
              .toList() ??
          [],
      totalPrice: (json['totalPrice'] ?? 0.0).toDouble(),
      bookingDate: DateTime.parse(json['bookingDate']),
      showTime: json['showTime'] ?? '',
    );
  }
  
  /// Convert Booking object to JSON
  Map<String, dynamic> toJson() {
    return {
      'bookingId': bookingId,
      'movie': movie.toJson(),
      'selectedSeats': selectedSeats.map((seat) => seat.toJson()).toList(),
      'totalPrice': totalPrice,
      'bookingDate': bookingDate.toIso8601String(),
      'showTime': showTime,
    };
  }
}



