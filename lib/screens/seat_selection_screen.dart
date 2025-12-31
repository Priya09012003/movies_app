import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/booking_provider.dart';
import '../services/seat_service.dart';
import '../models/seat.dart';
import '../screens/checkout_screen.dart';

/// Screen that displays the theater seat layout
/// Users can select/deselect seats by tapping on them
class SeatSelectionScreen extends StatefulWidget {
  const SeatSelectionScreen({super.key});

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  // Service to generate seat grid
  final SeatService _seatService = SeatService();
  
  // Whether the seat grid has been initialized
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    // Initialize seat grid when screen loads
    _initializeSeats();
  }

  /// Initialize the seat grid
  void _initializeSeats() {
    final bookingProvider =
        Provider.of<BookingProvider>(context, listen: false);
    
    // Generate a new seat grid
    List<List<Seat>> seatGrid = _seatService.generateSeatGrid();
    
    // Set the seat grid in the provider
    bookingProvider.setSeatGrid(seatGrid);
    
    setState(() {
      _isInitialized = true;
    });
  }

  /// Get the color for a seat based on its state
  Color _getSeatColor(Seat seat) {
    if (seat.isBooked) {
      // Already booked seats are red
      return Colors.red[400]!;
    } else if (seat.isSelected) {
      // Selected seats are green
      return Colors.green[400]!;
    } else {
      // Available seats are grey
      return Colors.grey[300]!;
    }
  }

  /// Get the icon for a seat based on its state
  IconData? _getSeatIcon(Seat seat) {
    if (seat.isBooked) {
      // Show X icon for booked seats
      return Icons.close;
    } else if (seat.isSelected) {
      // Show check icon for selected seats
      return Icons.check;
    }
    // No icon for available seats
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Seats'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: _isInitialized
          ? Consumer<BookingProvider>(
              // Rebuild when booking provider state changes
              builder: (context, bookingProvider, child) {
                List<List<Seat>> seatGrid = bookingProvider.seatGrid;
                List<Seat> selectedSeats = bookingProvider.getSelectedSeats();
                double totalPrice = bookingProvider.getTotalPrice();

                return Column(
                  children: [
                    // Screen indicator at the top
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      color: Colors.black87,
                      child: const Center(
                        child: Text(
                          'SCREEN',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 4,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Seat legend
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildLegendItem(
                            Colors.grey[300]!,
                            'Available',
                          ),
                          _buildLegendItem(
                            Colors.green[400]!,
                            'Selected',
                          ),
                          _buildLegendItem(
                            Colors.red[400]!,
                            'Booked',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Seat grid
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          // Make seat size responsive
                          double seatSize = constraints.maxWidth > 600 ? 35.0 : 30.0;
                          double fontSize = constraints.maxWidth > 600 ? 12.0 : 10.0;
                          
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: constraints.maxWidth > 600 ? 32.0 : 16.0,
                            ),
                            child: ListView.builder(
                              itemCount: seatGrid.length,
                              itemBuilder: (context, rowIndex) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: Row(
                                    children: [
                                      // Row label
                                      SizedBox(
                                        width: 30,
                                        child: Center(
                                          child: Text(
                                            seatGrid[rowIndex][0].row,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: constraints.maxWidth > 600 ? 18 : 16,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      // Seats in the row
                                      Expanded(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: List.generate(
                                            seatGrid[rowIndex].length,
                                            (colIndex) {
                                              Seat seat =
                                                  seatGrid[rowIndex][colIndex];
                                              return GestureDetector(
                                                onTap: () {
                                                  // Toggle seat selection
                                                  bookingProvider
                                                      .toggleSeatSelection(
                                                    rowIndex,
                                                    colIndex,
                                                  );
                                                },
                                                child: AnimatedContainer(
                                                  duration: const Duration(milliseconds: 200),
                                                  curve: Curves.easeInOut,
                                                  width: seatSize,
                                                  height: seatSize,
                                                  decoration: BoxDecoration(
                                                    color: _getSeatColor(seat),
                                                    borderRadius:
                                                        BorderRadius.circular(6),
                                                    border: Border.all(
                                                      color: seat.isSelected
                                                          ? Colors.deepPurple
                                                          : Colors.black26,
                                                      width: seat.isSelected ? 2 : 1,
                                                    ),
                                                    boxShadow: seat.isSelected
                                                        ? [
                                                            BoxShadow(
                                                              color: Colors.deepPurple.withValues(alpha: 0.3),
                                                              blurRadius: 8,
                                                              spreadRadius: 1,
                                                            ),
                                                          ]
                                                        : null,
                                                  ),
                                                  child: _getSeatIcon(seat) != null
                                                      ? Icon(
                                                          _getSeatIcon(seat),
                                                          color: Colors.white,
                                                          size: seatSize * 0.6,
                                                        )
                                                      : Center(
                                                          child: Text(
                                                            seat.column.toString(),
                                                            style: TextStyle(
                                                              color: seat.isBooked
                                                                  ? Colors.white
                                                                  : Colors
                                                                      .black54,
                                                              fontSize: fontSize,
                                                            ),
                                                          ),
                                                        ),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
                    // Summary and continue button
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.3),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const Offset(0, -3),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Selected seats summary
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Selected Seats: ${selectedSeats.length}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Total: \$${totalPrice.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepPurple,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          // Continue button
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: selectedSeats.isEmpty
                                  ? null
                                  : () {
                                      // Navigate to checkout screen
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const CheckoutScreen(),
                                        ),
                                      );
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepPurple,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                disabledBackgroundColor: Colors.grey[300],
                              ),
                              child: const Text(
                                'Continue',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            )
          : const Center(
              child: CircularProgressIndicator(),
            ),
    );
  }

  /// Build a legend item showing seat status
  Widget _buildLegendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.black26),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}

