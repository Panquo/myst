import 'package:myst/domain/models/movie.dart';

class MovieDetails extends Movie {
  // MovieDetails properties

  final String releaseDate;
  final String rated;
  final List<String> genres;
  final String overview;
  final Collection? belongsToCollection;
  final String imdbId;
  final int runtime;
  final String status;
  final String originalLanguage;

  // Constructor to initialize the MovieDetails object.
  MovieDetails({
    required this.releaseDate,
    required this.rated,
    required this.genres,
    required this.overview,
    required this.belongsToCollection,
    required this.imdbId,
    required this.runtime,
    required this.status,
    required this.originalLanguage,
    required super.tmdbID,
    required super.title,
    required super.year,
    super.poster,
  });

  // Creates a MovieDetails object from a JSON map.
  factory MovieDetails.fromJson(Map<String, dynamic> json) {
    return MovieDetails(
      title: json['title'],
      releaseDate: json['release_date'],
      rated: json['vote_average'].toString(),
      genres: List<String>.from(json['genres'].map((genre) => genre['name'])),
      overview: json['overview'],
      belongsToCollection: json['belongs_to_collection'] == null
          ? null
          : Collection.fromJson(json['belongs_to_collection']),
      imdbId: json['imdb_id'],
      runtime: json['runtime'],
      status: json['status'],
      originalLanguage: json['original_language'],
      tmdbID: json['id'],
      year: json['release_date'],
      poster: json['poster_path'],
    );
  }
}

class Collection {
  final int id;
  final String name;
  final String? posterPath;
  final String? backdropPath;

  Collection({
    required this.id,
    required this.name,
    this.posterPath,
    this.backdropPath,
  });

  factory Collection.fromJson(Map<String, dynamic> json) {
    return Collection(
      id: json['id'],
      name: json['name'],
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
    );
  }
}
