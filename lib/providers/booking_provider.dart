import 'package:flutter/foundation.dart';
import '../models/movie.dart';
import '../models/seat.dart';
import '../models/booking.dart';

/// Provider class to manage booking state throughout the app
/// This uses the Provider package for state management
class BookingProvider with ChangeNotifier {
  // Currently selected movie
  Movie? _selectedMovie;
  
  // Seat grid for the current booking
  List<List<Seat>> _seatGrid = [];
  
  // Current booking (after checkout)
  Booking? _currentBooking;
  
  // Getter for selected movie
  Movie? get selectedMovie => _selectedMovie;
  
  // Getter for seat grid
  List<List<Seat>> get seatGrid => _seatGrid;
  
  // Getter for current booking
  Booking? get currentBooking => _currentBooking;
  
  /// Set the selected movie
  /// This is called when user taps on a movie in the list
  void setSelectedMovie(Movie movie) {
    _selectedMovie = movie;
    notifyListeners(); // Notify all listeners that state has changed
  }
  
  /// Set the seat grid
  /// This is called when user navigates to seat selection
  void setSeatGrid(List<List<Seat>> grid) {
    _seatGrid = grid;
    notifyListeners();
  }
  
  /// Toggle seat selection
  /// When user taps a seat, this method is called to select/deselect it
  void toggleSeatSelection(int rowIndex, int colIndex) {
    if (rowIndex >= 0 &&
        rowIndex < _seatGrid.length &&
        colIndex >= 0 &&
        colIndex < _seatGrid[rowIndex].length) {
      Seat seat = _seatGrid[rowIndex][colIndex];
      
      // Don't allow selection of already booked seats
      if (!seat.isBooked) {
        seat.isSelected = !seat.isSelected;
        notifyListeners(); // Notify listeners to update UI
      }
    }
  }
  
  /// Get all currently selected seats
  List<Seat> getSelectedSeats() {
    List<Seat> selectedSeats = [];
    for (var row in _seatGrid) {
      for (var seat in row) {
        if (seat.isSelected) {
          selectedSeats.add(seat);
        }
      }
    }
    return selectedSeats;
  }
  
  /// Calculate total price for selected seats
  double getTotalPrice() {
    double total = 0.0;
    for (var row in _seatGrid) {
      for (var seat in row) {
        if (seat.isSelected) {
          total += seat.price;
        }
      }
    }
    return total;
  }
  
  /// Complete the booking and generate a booking ID
  /// This is called when user confirms payment
  void completeBooking(String showTime) {
    if (_selectedMovie == null) return;
    
    List<Seat> selectedSeats = getSelectedSeats();
    if (selectedSeats.isEmpty) return;
    
    // Generate a unique booking ID
    String bookingId = _generateBookingId();
    
    // Create the booking object
    _currentBooking = Booking(
      bookingId: bookingId,
      movie: _selectedMovie!,
      selectedSeats: selectedSeats,
      totalPrice: getTotalPrice(),
      bookingDate: DateTime.now(),
      showTime: showTime,
    );
    
    // Mark selected seats as booked
    for (var row in _seatGrid) {
      for (var seat in row) {
        if (seat.isSelected) {
          seat.isBooked = true;
          seat.isSelected = false;
        }
      }
    }
    
    notifyListeners();
  }
  
  /// Generate a unique booking ID
  /// Format: BK-YYYYMMDD-HHMMSS-XXXX
  String _generateBookingId() {
    DateTime now = DateTime.now();
    String datePart = '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';
    String timePart = '${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}${now.second.toString().padLeft(2, '0')}';
    String randomPart = (now.millisecond % 10000).toString().padLeft(4, '0');
    return 'BK-$datePart-$timePart-$randomPart';
  }
  
  /// Reset the booking state
  /// Call this when starting a new booking
  void resetBooking() {
    _selectedMovie = null;
    _seatGrid = [];
    _currentBooking = null;
    notifyListeners();
  }
}


