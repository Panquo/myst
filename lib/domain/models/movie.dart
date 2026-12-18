class Movie {
  final int tmdbID;
  final String title;
  final String year;
  final String? poster;
  final double? voteAverage;
  final double? voteCount;

  Movie({
    required this.tmdbID,
    required this.title,
    required this.year,
    this.poster,
    this.voteAverage,
    this.voteCount,
  });
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      tmdbID: json['id'],
      title: json['title'],
      year: json['release_date'],
      poster: json['poster_path'],
      voteAverage: json['vote_average'].toDouble(),
      voteCount: json['vote_count'].toDouble(),
    );
  }

  // Converts the Movie object into a map.
  Map<String, dynamic> toMap() {
    return {
      'tmdbID': tmdbID,
      'title': title,
      'year': year,
      'poster': poster,
      'voteAverage': voteAverage,
      'voteCount': voteCount,
    };
  }

  static Object? fromMap(Movie data) {
    return data;
  }
}