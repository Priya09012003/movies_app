import '../models/seat.dart';

/// Service class to handle seat-related operations
/// This class manages seat availability and booking status
class SeatService {
  // Number of rows in the theater
  static const int numberOfRows = 8;
  
  // Number of columns (seats per row) in the theater
  static const int numberOfColumns = 10;
  
  // Row labels (A, B, C, etc.)
  static const List<String> rowLabels = [
    'A',
    'B',
    'C',
    'D',
    'E',
    'F',
    'G',
    'H'
  ];
  
  /// Generate a grid of seats for the theater
  /// Returns a 2D list of seats arranged in rows and columns
  List<List<Seat>> generateSeatGrid() {
    List<List<Seat>> seatGrid = [];
    
    // Create seats for each row
    for (int rowIndex = 0; rowIndex < numberOfRows; rowIndex++) {
      List<Seat> rowSeats = [];
      
      // Create seats for each column in the row
      for (int colIndex = 1; colIndex <= numberOfColumns; colIndex++) {
        // Determine seat type based on row
        // Rows A-C are premium, D-F are regular, G-H are budget
        String seatType = 'regular';
        double price = 10.0;
        
        if (rowIndex < 3) {
          seatType = 'premium';
          price = 15.0;
        } else if (rowIndex >= 6) {
          seatType = 'budget';
          price = 8.0;
        }
        
        // Create a new seat
        Seat seat = Seat(
          row: rowLabels[rowIndex],
          column: colIndex,
          seatType: seatType,
          price: price,
          isBooked: false,
          isSelected: false,
        );
        
        rowSeats.add(seat);
      }
      
      seatGrid.add(rowSeats);
    }
    
    // Mark some random seats as already booked (mock data)
    _markBookedSeats(seatGrid);
    
    return seatGrid;
  }
  
  /// Mark some seats as already booked (mock data)
  /// In a real app, this would come from a database or API
  void _markBookedSeats(List<List<Seat>> seatGrid) {
    // Predefined list of booked seats for demonstration
    // Format: ['A1', 'B5', 'C3', etc.]
    List<String> bookedSeatIds = [
      'A1',
      'A2',
      'B7',
      'C3',
      'D5',
      'D6',
      'E2',
      'F8',
      'G4',
      'H9',
    ];
    
    // Mark the specified seats as booked
    for (var row in seatGrid) {
      for (var seat in row) {
        if (bookedSeatIds.contains(seat.seatId)) {
          seat.isBooked = true;
        }
      }
    }
  }
  
  /// Get the total price for selected seats
  /// Takes a list of selected seats and returns the sum of their prices
  double calculateTotalPrice(List<Seat> selectedSeats) {
    double total = 0.0;
    for (var seat in selectedSeats) {
      total += seat.price;
    }
    return total;
  }
  
  /// Get all selected seats from the seat grid
  /// Returns a list of seats that have isSelected = true
  List<Seat> getSelectedSeats(List<List<Seat>> seatGrid) {
    List<Seat> selectedSeats = [];
    for (var row in seatGrid) {
      for (var seat in row) {
        if (seat.isSelected) {
          selectedSeats.add(seat);
        }
      }
    }
    return selectedSeats;
  }
}


