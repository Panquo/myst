class MovieDetails {
  // MovieDetails properties
  final String title;
  final String releaseDate;
  final String rated;
  final List<String> genre;
  final String plot;
  final String? poster;

  // Constructor to initialize the MovieDetails object.
  MovieDetails({
    required this.title,
    required this.releaseDate,
    required this.rated,
    required this.genre,
    required this.plot,
    this.poster,
  });

  // Creates a MovieDetails object from a JSON map.
  factory MovieDetails.fromJson(Map<String, dynamic> json) {
    return MovieDetails(
      title: json['title'],
      releaseDate: json['release_date'],
      rated: json['vote_average'].toString(),
      genre: List<String>.from(json['genres'].map((genre) => genre['name'])),
      plot: json['overview'],
      poster: json['poster_path'],
    );
  }
}