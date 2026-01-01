/// Movie model class to represent movie data
/// This class holds all the information about a movie
class Movie {
  // Unique identifier for the movie
  final int id;
  
  // Movie title
  final String title;
  
  // Movie description/overview
  final String description;
  
  // URL for the movie poster image
  final String posterPath;
  
  // Movie rating (out of 10)
  final double rating;
  
  // Duration in minutes
  final int duration;
  
  // List of genres (e.g., ["Action", "Drama", "Thriller"])
  final List<String> genres;
  
  // Release date
  final String releaseDate;
  
  // Constructor to create a Movie object
  Movie({
    required this.id,
    required this.title,
    required this.description,
    required this.posterPath,
    required this.rating,
    required this.duration,
    required this.genres,
    required this.releaseDate,
  });
  
  /// Create a Movie object from JSON data
  /// This is useful when fetching data from an API
  /// Supports both TMDB and OMDb API formats
  factory Movie.fromJson(Map<String, dynamic> json) {
    // Parse runtime (handles both "136 min" format and numeric)
    int parseDuration(dynamic runtime) {
      if (runtime == null) return 120;
      if (runtime is int) return runtime;
      if (runtime is String) {
        final match = RegExp(r'(\d+)').firstMatch(runtime);
        return match != null ? int.parse(match.group(1)!) : 120;
      }
      return 120;
    }
    
    // Parse rating (handles both "7.6/10" format and numeric)
    double parseRating(dynamic rating) {
      if (rating == null) return 0.0;
      if (rating is num) return rating.toDouble();
      if (rating is String) {
        final match = RegExp(r'([\d.]+)').firstMatch(rating);
        return match != null ? double.parse(match.group(1)!) : 0.0;
      }
      return 0.0;
    }
    
    // Parse genres (handles both list and comma-separated string)
    List<String> parseGenres(dynamic genres) {
      if (genres == null) return [];
      if (genres is List) {
        return genres.map((g) => g is Map ? (g['name'] ?? g.toString()) : g.toString()).toList().cast<String>();
      }
      if (genres is String) {
        return genres.split(',').map((g) => g.trim()).toList();
      }
      return [];
    }
    
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? json['Title'] ?? '',
      description: json['description'] ?? json['overview'] ?? json['Plot'] ?? '',
      posterPath: json['posterPath'] ?? json['poster_path'] ?? json['Poster'] ?? '',
      rating: parseRating(json['rating'] ?? json['vote_average'] ?? json['imdbRating']),
      duration: parseDuration(json['duration'] ?? json['runtime'] ?? json['Runtime']),
      genres: parseGenres(json['genres'] ?? json['Genre']),
      releaseDate: json['releaseDate'] ?? json['release_date'] ?? json['Released'] ?? '',
    );
  }
  
  /// Convert Movie object to JSON
  /// Useful for storing data locally
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'posterPath': posterPath,
      'rating': rating,
      'duration': duration,
      'genres': genres,
      'releaseDate': releaseDate,
    };
  }
}



