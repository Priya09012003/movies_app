import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/booking_provider.dart';
import '../services/seat_service.dart';
import '../models/seat.dart';
import '../constants/colors.dart';
import '../routes/app_routes.dart';
import '../widgets/custom_dropdown.dart';
import '../widgets/custom_button.dart';
import '../widgets/error_message.dart';

class SeatSelectionScreen extends StatefulWidget {
  const SeatSelectionScreen({super.key});

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  final SeatService _seatService = SeatService();
  bool _isInitialized = false;
  
  String _selectedDate = '12 Jun';
  int _selectedSeatCount = 2;
  String? _selectedTimeSlot;
  
  final List<String> _availableDates = ['12 Jun', '13 Jun', '14 Jun', '15 Jun'];
  final List<int> _availableSeatCounts = [1, 2, 3, 4, 5, 6];
  final List<String> _timeSlots = ['1:00 PM', '3:00 PM', '7:30 PM', '9:00 PM'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeSeats();
    });
  }

  void _initializeSeats() {
    final bookingProvider =
        Provider.of<BookingProvider>(context, listen: false);
    List<List<Seat>> seatGrid = _seatService.generateSeatGrid();
    bookingProvider.setSeatGrid(seatGrid);
    setState(() {
      _isInitialized = true;
    });
  }

  Color _getSeatColor(Seat seat) {
    if (seat.isBooked) {
      return AppColors.seatBooked;
    } else if (seat.isSelected) {
      return AppColors.seatSelected;
    } else {
      return AppColors.seatAvailable;
    }
  }

  IconData? _getSeatIcon(Seat seat) {
    if (seat.isBooked) {
      return Icons.close;
    } else if (seat.isSelected) {
      return Icons.check;
    }
    return null;
  }

  String? _getBookNowErrorMessage(List<Seat> selectedSeats) {
    if (selectedSeats.isEmpty) {
      return 'Please select at least one seat';
    }
    if (_selectedTimeSlot == null) {
      return 'Please select a time slot to continue';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final selectedMovie = Provider.of<BookingProvider>(context, listen: false).selectedMovie;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          selectedMovie?.title ?? 'Select Seats',
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: _isInitialized
          ? Consumer<BookingProvider>(
              builder: (context, bookingProvider, child) {
                final seatGrid = bookingProvider.seatGrid;
                final selectedSeats = bookingProvider.getSelectedSeats();
                final errorMessage = _getBookNowErrorMessage(selectedSeats);
                final canBook = errorMessage == null;

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          CustomDropdown<String>(
                            value: _selectedDate,
                            displayText: _selectedDate,
                            items: _availableDates,
                            getLabel: (date) => date,
                            onChanged: (date) {
                              setState(() {
                                _selectedDate = date;
                              });
                            },
                          ),
                          const SizedBox(width: 12),
                          CustomDropdown<int>(
                            value: _selectedSeatCount,
                            displayText: '+ $_selectedSeatCount Seats',
                            items: _availableSeatCounts,
                            getLabel: (count) => '$count Seats',
                            onChanged: (count) {
                              setState(() {
                                _selectedSeatCount = count;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'AMC Mercado 20, Santa Clara, California',
                        style: TextStyle(
                          color: AppColors.whiteWithOpacity(0.7),
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: CustomPaint(
                        painter: _ScreenPainter(),
                      child: const Center(
                          child: Padding(
                            padding: EdgeInsets.only(top: 20),
                        child: Text(
                          'SCREEN',
                          style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 2,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          const double seatSize = 28.0;
                          const double fontSize = 10.0;
                          
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: ListView.builder(
                              itemCount: seatGrid.length,
                              itemBuilder: (context, rowIndex) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 6.0),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 24,
                                        child: Center(
                                          child: Text(
                                            seatGrid[rowIndex][0].row,
                                            style: const TextStyle(
                                              color: AppColors.textSecondary,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: List.generate(
                                            seatGrid[rowIndex].length,
                                            (colIndex) {
                                              final seat = seatGrid[rowIndex][colIndex];
                                              return GestureDetector(
                                                onTap: () {
                                                  bookingProvider.toggleSeatSelection(
                                                    rowIndex,
                                                    colIndex,
                                                  );
                                                },
                                                child: AnimatedContainer(
                                                  duration: const Duration(
                                                      milliseconds: 200),
                                                  width: seatSize,
                                                  height: seatSize,
                                                  decoration: BoxDecoration(
                                                    color: _getSeatColor(seat),
                                                    borderRadius:
                                                        BorderRadius.circular(4),
                                                  ),
                                                  child: _getSeatIcon(seat) != null
                                                      ? Icon(
                                                          _getSeatIcon(seat),
                                                          color: seat.isSelected
                                                              ? AppColors.accentDark
                                                              : AppColors.textPrimary,
                                                          size: seatSize * 0.5,
                                                        )
                                                      : Center(
                                                          child: Text(
                                                            seat.column.toString(),
                                                            style: TextStyle(
                                                              color: seat.isBooked
                                                                  ? AppColors.textPrimary
                                                                  : seat.isSelected
                                                                      ? AppColors.accentDark
                                                                      : AppColors.textTertiary,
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
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.blackWithOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, -2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Select Slot',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                              ),
                            ),
                          const SizedBox(height: 12),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: _timeSlots.map((time) {
                                final isSelected = _selectedTimeSlot == time;
                                return Padding(
                                  padding: const EdgeInsets.only(right: 12),
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _selectedTimeSlot = time;
                                      });
                                    },
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 200),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? AppColors.accent
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: isSelected
                                              ? AppColors.accent
                                              : AppColors.borderMedium,
                                          width: 1,
                                        ),
                                      ),
                                      child: Text(
                                        time,
                                        style: TextStyle(
                                          color: isSelected
                                              ? AppColors.accentDark
                                              : AppColors.textPrimary,
                                          fontSize: 14,
                                          fontWeight: isSelected
                                              ? FontWeight.w600
                                              : FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          if (selectedSeats.isNotEmpty) ...[
                            const SizedBox(height: 20),
                            if (errorMessage != null)
                              ErrorMessage(message: errorMessage!),
                            if (errorMessage != null) const SizedBox(height: 12),
                            CustomButton(
                              text: 'Book Now',
                              onPressed: canBook
                                  ? () {
                                      bookingProvider.completeBooking(_selectedTimeSlot!);
                                      Navigator.pushNamed(
                                        context,
                                        AppRoutes.confirmation,
                                      );
                                    }
                                  : null,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                );
              },
            )
          : const Center(
              child: CircularProgressIndicator(color: AppColors.textPrimary),
            ),
    );
  }
}

// Custom painter for curved screen
class _ScreenPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.seatBooked
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height * 0.3);
    path.quadraticBezierTo(
      size.width / 2,
      size.height * 0.1,
      size.width,
      size.height * 0.3,
    );
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
