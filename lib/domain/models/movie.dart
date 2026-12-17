class Movie {
  final int tmdbID;
  final String title;
  final String year;
  final String? poster;

  Movie({
    required this.tmdbID,
    required this.title,
    required this.year,
    this.poster,
  });
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      tmdbID: json['id'],
      title: json['title'],
      year: json['release_date'],
      poster: json['poster_path'],
    );
  }

  // Converts the Movie object into a map.
  Map<String, dynamic> toMap() {
    return {
      'tmdbID': tmdbID,
      'title': title,
      'year': year,
      'poster': poster,
    };
  }

  static Object? fromMap(Movie data) {
    return data;
  }
}