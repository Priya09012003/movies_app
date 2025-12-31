import 'package:flutter_test/flutter_test.dart';
import 'package:movie_app/models/seat.dart';
import 'package:movie_app/services/seat_service.dart';

/// Unit tests for seat selection logic
/// These tests verify that seat selection functionality works correctly
void main() {
  group('Seat Model Tests', () {
    test('Seat ID should be correctly formatted', () {
      // Create a seat with row A and column 5
      Seat seat = Seat(row: 'A', column: 5);
      
      // Verify the seat ID is "A5"
      expect(seat.seatId, equals('A5'));
    });

    test('Seat should be selectable when not booked', () {
      // Create an available seat
      Seat seat = Seat(
        row: 'B',
        column: 3,
        isBooked: false,
        isSelected: false,
      );
      
      // Verify initial state
      expect(seat.isBooked, isFalse);
      expect(seat.isSelected, isFalse);
      
      // Select the seat
      seat.isSelected = true;
      
      // Verify seat is now selected
      expect(seat.isSelected, isTrue);
    });

    test('Seat copyWith should create a new instance with updated values', () {
      // Create original seat
      Seat originalSeat = Seat(
        row: 'C',
        column: 7,
        isBooked: false,
        isSelected: false,
        price: 10.0,
      );
      
      // Create a copy with updated values
      Seat updatedSeat = originalSeat.copyWith(
        isSelected: true,
        price: 15.0,
      );
      
      // Verify original is unchanged
      expect(originalSeat.isSelected, isFalse);
      expect(originalSeat.price, equals(10.0));
      
      // Verify copy has updated values
      expect(updatedSeat.isSelected, isTrue);
      expect(updatedSeat.price, equals(15.0));
      
      // Verify other values are preserved
      expect(updatedSeat.row, equals(originalSeat.row));
      expect(updatedSeat.column, equals(originalSeat.column));
    });
  });

  group('Seat Service Tests', () {
    test('Should generate correct number of seats', () {
      // Create seat service
      SeatService seatService = SeatService();
      
      // Generate seat grid
      List<List<Seat>> seatGrid = seatService.generateSeatGrid();
      
      // Verify we have the correct number of rows
      expect(seatGrid.length, equals(8));
      
      // Verify each row has the correct number of columns
      for (var row in seatGrid) {
        expect(row.length, equals(10));
      }
    });

    test('Should calculate total price correctly', () {
      // Create seat service
      SeatService seatService = SeatService();
      
      // Create a list of selected seats with different prices
      List<Seat> selectedSeats = [
        Seat(row: 'A', column: 1, price: 15.0, isSelected: true),
        Seat(row: 'A', column: 2, price: 15.0, isSelected: true),
        Seat(row: 'D', column: 5, price: 10.0, isSelected: true),
        Seat(row: 'G', column: 3, price: 8.0, isSelected: true),
      ];
      
      // Calculate total price
      double totalPrice = seatService.calculateTotalPrice(selectedSeats);
      
      // Verify total is correct (15 + 15 + 10 + 8 = 48)
      expect(totalPrice, equals(48.0));
    });

    test('Should return empty list when no seats are selected', () {
      // Create seat service
      SeatService seatService = SeatService();
      
      // Generate seat grid
      List<List<Seat>> seatGrid = seatService.generateSeatGrid();
      
      // Get selected seats (none should be selected initially)
      List<Seat> selectedSeats = seatService.getSelectedSeats(seatGrid);
      
      // Verify no seats are selected
      expect(selectedSeats.isEmpty, isTrue);
    });

    test('Should return only selected seats', () {
      // Create seat service
      SeatService seatService = SeatService();
      
      // Generate seat grid
      List<List<Seat>> seatGrid = seatService.generateSeatGrid();
      
      // Manually select some seats
      seatGrid[0][1].isSelected = true; // A2
      seatGrid[2][4].isSelected = true; // C5
      seatGrid[5][7].isSelected = true; // F8
      
      // Get selected seats
      List<Seat> selectedSeats = seatService.getSelectedSeats(seatGrid);
      
      // Verify we have 3 selected seats
      expect(selectedSeats.length, equals(3));
      
      // Verify the correct seats are selected
      expect(selectedSeats.any((seat) => seat.seatId == 'A2'), isTrue);
      expect(selectedSeats.any((seat) => seat.seatId == 'C5'), isTrue);
      expect(selectedSeats.any((seat) => seat.seatId == 'F8'), isTrue);
    });
  });
}


