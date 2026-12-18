import 'package:myst/domain/models/movie.dart';

class MovieDTO {
  final int tmdbID;
  final bool adult;
  final String overview;
  final String releaseDate;
  final List<int> genreIds;
  final String originalTitle;
  final String originalLanguage;
  final double popularity;
  final String title;
  final String? posterPath;
  final bool video;
  final double voteAverage;
  final int voteCount;
  final String? backdropPath;

  MovieDTO({
    required this.tmdbID,
    required this.title,
    required this.releaseDate,
    required this.posterPath,
    required this.backdropPath,
    required this.adult,
    required this.overview,
    required this.genreIds,
    required this.originalTitle,
    required this.originalLanguage,
    required this.popularity,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });
  factory MovieDTO.fromJson(Map<String, dynamic> json) {
    return MovieDTO(
      tmdbID: json['id'],
      title: json['title'],
      releaseDate: json['release_date'],
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
      adult: json['adult'],
      overview: json['overview'],
      genreIds: List<int>.from(json['genre_ids']),
      originalTitle: json['original_title'],
      originalLanguage: json['original_language'],
      popularity: json['popularity'],
      video: json['video'],
      voteAverage: json['vote_average'].toDouble(),
      voteCount: json['vote_count'],
    );
  }

  Movie toDomain() {
    return Movie(
      tmdbID: tmdbID,
      title: title,
      year: releaseDate,
      poster: posterPath,
    );
  }
}
