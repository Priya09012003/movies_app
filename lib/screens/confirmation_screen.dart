import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/booking_provider.dart';
import '../constants/colors.dart';
import '../routes/app_routes.dart';
import '../widgets/info_row.dart';
import '../widgets/custom_button.dart';

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => _navigateToHome(context),
        ),
      ),
      body: Consumer<BookingProvider>(
        builder: (context, bookingProvider, child) {
          final booking = bookingProvider.currentBooking;

          if (booking == null) {
            return const Center(
              child: Text(
                'No booking found',
                style: TextStyle(color: AppColors.textPrimary),
              ),
            );
          }

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_circle,
                      color: AppColors.success,
                      size: 60,
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Booking Confirmed!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your tickets are ready',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.whiteWithOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(24.0),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.borderLight,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InfoRow(
                          label: 'Booking ID',
                          value: booking.bookingId,
                          isHighlighted: true,
                        ),
                        const SizedBox(height: 24),
                        Container(
                          height: 1,
                          color: AppColors.borderLight,
                        ),
                        const SizedBox(height: 24),
                        InfoRow(
                          label: 'Movie',
                          value: booking.movie.title,
                        ),
                        const SizedBox(height: 20),
                        InfoRow(
                          label: 'Show Time',
                          value: booking.showTime,
                        ),
                        const SizedBox(height: 20),
                        InfoRow(
                          label: 'Seats',
                          value: booking.selectedSeats
                              .map((seat) => seat.seatId)
                              .join(', '),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          height: 1,
                          color: AppColors.borderLight,
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total Amount',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.whiteWithOpacity(0.7),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              '\$${booking.totalPrice.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  CustomButton(
                    text: 'Back to Home',
                    onPressed: () => _navigateToHome(context),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _navigateToHome(BuildContext context) {
    final bookingProvider =
        Provider.of<BookingProvider>(context, listen: false);
    bookingProvider.resetBooking();
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.movieList,
      (route) => false,
    );
  }
}
