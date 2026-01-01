import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

/// Service class to handle movie-related API calls
/// This class fetches movie data from OMDb API
class MovieService {
  // Base URL for OMDb API
  static const String baseUrl = 'http://www.omdbapi.com';
  
  // API key for OMDb
  static const String apiKey = 'af203f6f';
  
  // List of popular movie IMDb IDs to fetch
  // You can customize this list with your favorite movies
  static const List<String> popularMovieIds = [
    'tt0468569', // The Dark Knight
    'tt1375666', // Inception
    'tt0816692', // Interstellar
    'tt0133093', // The Matrix
    'tt0110912', // Pulp Fiction
    'tt0111161', // The Shawshank Redemption
    'tt0120737', // The Lord of the Rings: The Fellowship of the Ring
    'tt0167260', // The Lord of the Rings: The Return of the King
    'tt0076759', // Star Wars
    'tt0109830', // Forrest Gump
    'tt0068646', // The Godfather
    'tt0114369', // Se7en
    'tt0137523', // Fight Club
    'tt0108052', // Schindler's List
    'tt0073486', // One Flew Over the Cuckoo's Nest
  ];
  
  /// Parse runtime string (e.g., "136 min") to minutes (int)
  int _parseRuntime(String? runtime) {
    if (runtime == null || runtime == 'N/A') return 120;
    final match = RegExp(r'(\d+)').firstMatch(runtime);
    return match != null ? int.parse(match.group(1)!) : 120;
  }
  
  /// Parse rating string (e.g., "7.6/10") to double
  double _parseRating(String? rating) {
    if (rating == null || rating == 'N/A') return 0.0;
    final match = RegExp(r'([\d.]+)').firstMatch(rating);
    return match != null ? double.parse(match.group(1)!) : 0.0;
  }
  
  /// Parse genre string (e.g., "Action, Adventure, Comedy") to List
  List<String> _parseGenres(String? genre) {
    if (genre == null || genre == 'N/A') return [];
    return genre.split(',').map((g) => g.trim()).toList();
  }
  
  /// Fetch a list of popular movies from the API
  /// Returns a list of Movie objects
  Future<List<Movie>> getPopularMovies() async {
    try {
      List<Movie> movies = [];
      
      // Fetch each movie by its IMDb ID
      for (String imdbId in popularMovieIds) {
        try {
          final movie = await getMovieByImdbId(imdbId);
          movies.add(movie);
        } catch (e) {
          // Skip movies that fail to load
          continue;
        }
      }
      
      if (movies.isEmpty) {
        throw Exception('No movies could be loaded from the API');
      }
      
      return movies;
    } catch (e) {
      throw Exception('Error fetching movies: $e');
    }
  }
  
  /// Fetch a movie by its IMDb ID
  Future<Movie> getMovieByImdbId(String imdbId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/?i=$imdbId&apikey=$apiKey'),
      );
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        
        // Check if the response indicates an error
        if (data['Response'] == 'False') {
          throw Exception(data['Error'] ?? 'Movie not found');
        }
        
        // Parse the OMDb response format
        return Movie(
          id: _parseImdbIdToInt(data['imdbID'] ?? '0'),
          title: data['Title'] ?? '',
          description: data['Plot'] ?? '',
          posterPath: data['Poster'] ?? '',
          rating: _parseRating(data['imdbRating']),
          duration: _parseRuntime(data['Runtime']),
          genres: _parseGenres(data['Genre']),
          releaseDate: data['Released'] ?? '',
        );
      } else {
        throw Exception('Failed to load movie: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching movie: $e');
    }
  }
  
  /// Convert IMDb ID (e.g., "tt0468569") to an integer for the Movie model
  int _parseImdbIdToInt(String imdbId) {
    // Extract numbers from IMDb ID (e.g., "tt0468569" -> 468569)
    final match = RegExp(r'\d+').firstMatch(imdbId);
    return match != null ? int.parse(match.group(0)!) : 0;
  }
  
  /// Search for movies by title
  Future<List<Movie>> searchMovies(String query) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/?s=${Uri.encodeComponent(query)}&apikey=$apiKey'),
      );
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        
        if (data['Response'] == 'False') {
          return [];
        }
        
        final List<dynamic> searchResults = data['Search'] ?? [];
        List<Movie> movies = [];
        
        // Fetch full details for each search result
        for (var result in searchResults) {
          if (result['imdbID'] != null) {
            try {
              final movie = await getMovieByImdbId(result['imdbID']);
              movies.add(movie);
            } catch (e) {
              continue;
            }
          }
        }
        
        return movies;
      } else {
        throw Exception('Failed to search movies: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error searching movies: $e');
    }
  }
  
  /// Fetch detailed movie information by IMDb ID
  /// This is the same as getMovieByImdbId but kept for compatibility
  Future<Movie> getMovieDetails(int movieId) async {
    // Since OMDb uses IMDb IDs (strings), we'll need to search differently
    // For now, this will throw an error. Use getMovieByImdbId instead.
    throw Exception(
      'Use getMovieByImdbId(String imdbId) instead. '
      'OMDb uses IMDb IDs (e.g., "tt0468569") not numeric IDs.'
    );
  }
  
  /// Get the full image URL for a movie poster
  /// OMDb already returns full URLs, so this just returns the path as-is
  static String getImageUrl(String posterPath) {
    // OMDb already returns full URLs for posters
    if (posterPath.isEmpty || posterPath == 'N/A') {
      return 'https://via.placeholder.com/500x750?text=No+Poster';
    }
    return posterPath;
  }
}


