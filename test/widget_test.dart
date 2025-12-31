// Widget tests for the Movie Booking App
//
// These tests verify that the main widgets of the app are working correctly.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:movie_app/main.dart';
import 'package:movie_app/providers/booking_provider.dart';
import 'package:movie_app/screens/movie_list_screen.dart';

void main() {
  testWidgets('App loads and shows movie list screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app bar title is displayed
    expect(find.text('Movie Booking App'), findsOneWidget);
    
    // Wait for initial frame
    await tester.pump();
    
    // Verify that the screen is showing (either loading, error, or movie list)
    // The screen should have some content
    expect(find.byType(MovieListScreen), findsOneWidget);
  });

  testWidgets('Provider is available in widget tree', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const MyApp());

    // Verify that BookingProvider is available
    final bookingProvider = tester.element(find.byType(MovieListScreen)).read<BookingProvider?>();
    expect(bookingProvider, isNotNull);
  });
}
