# Movie Booking App

A modern Flutter application for browsing movies and booking theater seats. This app integrates with the OMDb API to fetch movie data and provides a seamless booking experience with seat selection and checkout functionality.

## Features

- 🎬 **Movie Discovery**: Browse popular movies fetched from OMDb API
- 🔍 **Movie Search**: Search for movies by title
- 📱 **Movie Details**: View detailed information including ratings, duration, genres, and plot
- 🪑 **Interactive Seat Selection**: Visual seat map with selection capabilities
- 💳 **Checkout Process**: Review selections and complete bookings
- ✅ **Booking Confirmation**: Receive booking confirmation with unique booking ID
- 🌙 **Dark Theme**: Modern dark theme UI with Material Design 3
- 📱 **Multi-Platform**: Supports Android, iOS, Web, Windows, Linux, and macOS

## Screenshots

The app includes the following screens:
- **Movie List Screen**: Browse all available movies
- **Movie Detail Screen**: View movie information and book tickets
- **Seat Selection Screen**: Select your preferred seats
- **Checkout Screen**: Review booking details and payment
- **Confirmation Screen**: Booking confirmation with details

## Prerequisites

Before you begin, ensure you have the following installed:
- Flutter SDK (3.8.1 or higher)
- Dart SDK (comes with Flutter)
- Android Studio / Xcode (for mobile development)
- VS Code or Android Studio (recommended IDEs)

## Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd movie_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## API Configuration

This app uses the OMDb API to fetch movie data. The API key is currently hardcoded in the `MovieService` class. 

**Note**: For production use, consider:
- Moving the API key to environment variables
- Using a `.env` file with the `flutter_dotenv` package
- Storing it securely in your backend if you have one

### Getting Your Own API Key (Optional)

1. Visit [OMDb API](http://www.omdbapi.com/apikey.aspx)
2. Sign up for a free API key
3. Replace the `apiKey` constant in `lib/services/movie_service.dart`

## Project Structure

```
lib/
├── constants/
│   └── colors.dart          # App color constants
├── models/
│   ├── booking.dart         # Booking data model
│   ├── movie.dart           # Movie data model
│   └── seat.dart            # Seat data model
├── providers/
│   └── booking_provider.dart # State management with Provider
├── routes/
│   └── app_routes.dart      # App navigation routes
├── screens/
│   ├── checkout_screen.dart
│   ├── confirmation_screen.dart
│   ├── movie_detail_screen.dart
│   ├── movie_list_screen.dart
│   └── seat_selection_screen.dart
├── services/
│   ├── movie_service.dart   # OMDb API integration
│   └── seat_service.dart    # Seat grid generation
├── widgets/
│   ├── custom_button.dart
│   ├── custom_dropdown.dart
│   ├── custom_tab.dart
│   ├── empty_state.dart
│   ├── error_message.dart
│   ├── info_row.dart
│   └── movie_card.dart
└── main.dart                # App entry point
```

## Dependencies

### Main Dependencies
- **flutter**: Flutter SDK
- **provider** (^6.1.1): State management solution
- **http** (^1.2.0): HTTP requests for API calls
- **cached_network_image** (^3.3.1): Image loading and caching

### Dev Dependencies
- **flutter_test**: Testing framework
- **flutter_lints** (^5.0.0): Linting rules

## Usage

1. **Browse Movies**: The app starts with a list of popular movies fetched from OMDb API
2. **View Details**: Tap on any movie card to see detailed information
3. **Book Tickets**: Tap "Book Now" to start the booking process
4. **Select Seats**: Choose your preferred seats from the interactive seat map
5. **Checkout**: Review your selection and proceed to checkout
6. **Confirm**: Complete the booking and receive a confirmation with booking ID

## State Management

The app uses the **Provider** package for state management. The `BookingProvider` manages:
- Selected movie
- Seat grid and selections
- Current booking information
- Booking calculations

## Building for Production

### Android
```bash
flutter build apk --release
# or
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

### Windows
```bash
flutter build windows --release
```

## Testing

Run tests with:
```bash
flutter test
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- [OMDb API](http://www.omdbapi.com/) for providing movie data
- Flutter team for the amazing framework
- Material Design 3 for UI guidelines

## Support

If you encounter any issues or have questions, please open an issue on the repository.

---

Made with ❤️ using Flutter
