/// Seat model class to represent a single seat in the theater
/// Each seat has a row, column, and booking status
class Seat {
  // Row identifier (e.g., 'A', 'B', 'C')
  final String row;
  
  // Column number (e.g., 1, 2, 3)
  final int column;
  
  // Whether this seat is already booked by someone else
  bool isBooked;
  
  // Whether this seat is selected by the current user
  bool isSelected;
  
  // Seat type (e.g., 'regular', 'premium', 'vip')
  final String seatType;
  
  // Price for this seat
  final double price;
  
  // Constructor to create a Seat object
  Seat({
    required this.row,
    required this.column,
    this.isBooked = false,
    this.isSelected = false,
    this.seatType = 'regular',
    this.price = 10.0,
  });
  
  /// Get a unique identifier for this seat
  /// Format: "A1", "B5", etc.
  String get seatId => '$row$column';
  
  /// Create a Seat object from JSON data
  factory Seat.fromJson(Map<String, dynamic> json) {
    return Seat(
      row: json['row'] ?? '',
      column: json['column'] ?? 0,
      isBooked: json['isBooked'] ?? false,
      isSelected: json['isSelected'] ?? false,
      seatType: json['seatType'] ?? 'regular',
      price: (json['price'] ?? 10.0).toDouble(),
    );
  }
  
  /// Convert Seat object to JSON
  Map<String, dynamic> toJson() {
    return {
      'row': row,
      'column': column,
      'isBooked': isBooked,
      'isSelected': isSelected,
      'seatType': seatType,
      'price': price,
    };
  }
  
  /// Create a copy of this seat with updated values
  Seat copyWith({
    String? row,
    int? column,
    bool? isBooked,
    bool? isSelected,
    String? seatType,
    double? price,
  }) {
    return Seat(
      row: row ?? this.row,
      column: column ?? this.column,
      isBooked: isBooked ?? this.isBooked,
      isSelected: isSelected ?? this.isSelected,
      seatType: seatType ?? this.seatType,
      price: price ?? this.price,
    );
  }
}



