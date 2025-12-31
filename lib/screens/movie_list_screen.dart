import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';
import '../providers/booking_provider.dart';
import '../screens/movie_detail_screen.dart';
import '../widgets/movie_card.dart';

/// Screen that displays a list of movies
/// This is the home screen of the app
class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  // Service to fetch movie data
  final MovieService _movieService = MovieService();
  
  // List to store fetched movies
  List<Movie> _movies = [];
  
  // Loading state
  bool _isLoading = true;
  
  // Error message if something goes wrong
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    // Fetch movies when the screen loads
    _loadMovies();
  }

  /// Fetch movies from the API
  Future<void> _loadMovies() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Get movies from the service
      List<Movie> movies = await _movieService.getPopularMovies();
      setState(() {
        _movies = movies;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to load movies. Please try again.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App bar with title
      appBar: AppBar(
        title: const Text(
          'Movie Booking App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      // Body content
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : _errorMessage != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _errorMessage!,
                        style: const TextStyle(color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _loadMovies,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : _movies.isEmpty
                  ? const Center(
                      child: Text('No movies available'),
                    )
                  : RefreshIndicator(
                      // Allow pull-to-refresh
                      onRefresh: _loadMovies,
                      child: LayoutBuilder(
                        // Make the grid responsive based on screen width
                        builder: (context, constraints) {
                          // Calculate number of columns based on screen width
                          // For small screens: 2 columns
                          // For medium screens: 3 columns
                          // For large screens: 4 columns
                          int crossAxisCount = 2;
                          if (constraints.maxWidth > 600) {
                            crossAxisCount = 3;
                          }
                          if (constraints.maxWidth > 900) {
                            crossAxisCount = 4;
                          }
                          
                          return Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: GridView.builder(
                              // Create a responsive grid layout
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: crossAxisCount,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                                childAspectRatio: 0.7,
                              ),
                              itemCount: _movies.length,
                              itemBuilder: (context, index) {
                                Movie movie = _movies[index];
                                return MovieCard(
                                  movie: movie,
                                  onTap: () {
                                    // When user taps a movie card, navigate to detail screen
                                    // Set the selected movie in the provider
                                    Provider.of<BookingProvider>(context,
                                            listen: false)
                                        .setSelectedMovie(movie);
                                    
                                    // Navigate to movie detail screen
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            MovieDetailScreen(movie: movie),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
    );
  }
}


