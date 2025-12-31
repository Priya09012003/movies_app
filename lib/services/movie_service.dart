import '../models/movie.dart';

/// Service class to handle movie-related API calls
/// This class fetches movie data from a REST API
class MovieService {
  // Base URL for The Movie DB API
  // You can replace this with your own API or use a mock service
  static const String baseUrl = 'https://api.themoviedb.org/3';
  
  // API key for The Movie DB (you'll need to get your own key)
  // For demo purposes, we'll use a mock endpoint
  static const String apiKey = 'YOUR_API_KEY_HERE';
  
  // Base URL for movie poster images
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';
  
  /// Fetch a list of popular movies from the API
  /// Returns a list of Movie objects
  Future<List<Movie>> getPopularMovies() async {
    try {
      // For demo purposes, we'll use mock data
      // In production, you would make an actual API call:
      // final response = await http.get(
      //   Uri.parse('$baseUrl/movie/popular?api_key=$apiKey'),
      // );
      
      // Mock data for demonstration
      // In a real app, you would parse the API response
      return _getMockMovies();
    } catch (e) {
      // If API call fails, return mock data as fallback
      // In production, you might want to log this error properly
      return _getMockMovies();
    }
  }
  
  /// Get mock movie data for demonstration
  /// This simulates API data
  List<Movie> _getMockMovies() {
    return [
      Movie(
        id: 1,
        title: 'The Dark Knight',
        description:
            'When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest psychological and physical tests of his ability to fight injustice.',
        posterPath: 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
        rating: 9.0,
        duration: 152,
        genres: ['Action', 'Crime', 'Drama'],
        releaseDate: '2008-07-18',
      ),
      Movie(
        id: 2,
        title: 'Inception',
        description:
            'A skilled thief is given a chance at redemption if he can pull off an impossible heist: planting an idea in someone\'s mind through dream-sharing technology.',
        posterPath: 'https://image.tmdb.org/t/p/w500/oYuLEt3zVCKq57qu2F8dT7NIa6f.jpg',
        rating: 8.8,
        duration: 148,
        genres: ['Action', 'Sci-Fi', 'Thriller'],
        releaseDate: '2010-07-16',
      ),
      Movie(
        id: 3,
        title: 'Interstellar',
        description:
            'A team of explorers travel through a wormhole in space in an attempt to ensure humanity\'s survival.',
        posterPath: 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
        rating: 8.6,
        duration: 169,
        genres: ['Adventure', 'Drama', 'Sci-Fi'],
        releaseDate: '2014-11-07',
      ),
      Movie(
        id: 4,
        title: 'The Matrix',
        description:
            'A computer hacker learns from mysterious rebels about the true nature of his reality and his role in the war against its controllers.',
        posterPath: 'https://image.tmdb.org/t/p/w500/f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg',
        rating: 8.7,
        duration: 136,
        genres: ['Action', 'Sci-Fi'],
        releaseDate: '1999-03-31',
      ),
      Movie(
        id: 5,
        title: 'Pulp Fiction',
        description:
            'The lives of two mob hitmen, a boxer, a gangster and his wife, and a pair of diner bandits intertwine in four tales of violence and redemption.',
        posterPath: 'https://image.tmdb.org/t/p/w500/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg',
        rating: 8.9,
        duration: 154,
        genres: ['Crime', 'Drama'],
        releaseDate: '1994-10-14',
      ),
      Movie(
        id: 6,
        title: 'The Shawshank Redemption',
        description:
            'Two imprisoned men bond over a number of years, finding solace and eventual redemption through acts of common decency.',
        posterPath: 'https://image.tmdb.org/t/p/w500/q6y0Go1tsGEsmtFryDOJo3dEmqu.jpg',
        rating: 9.3,
        duration: 142,
        genres: ['Drama'],
        releaseDate: '1994-09-23',
      ),
    ];
  }
  
  /// Get the full image URL for a movie poster
  /// Takes a poster path and returns the complete URL
  static String getImageUrl(String posterPath) {
    if (posterPath.startsWith('http')) {
      return posterPath;
    }
    return '$imageBaseUrl$posterPath';
  }
}


