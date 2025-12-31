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
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? json['overview'] ?? '',
      posterPath: json['posterPath'] ?? json['poster_path'] ?? '',
      rating: (json['rating'] ?? json['vote_average'] ?? 0.0).toDouble(),
      duration: json['duration'] ?? json['runtime'] ?? 120,
      genres: json['genres'] is List
          ? List<String>.from(json['genres'])
          : (json['genre_ids'] != null
              ? List<String>.from(json['genre_ids'])
              : []),
      releaseDate: json['releaseDate'] ?? json['release_date'] ?? '',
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



