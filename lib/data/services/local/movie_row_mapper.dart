import 'package:myst/data/services/local/database.dart';
import 'package:myst/domain/models/movie.dart';
import 'package:myst/domain/models/movie_detail.dart';
import 'package:drift/drift.dart';

extension MovieRowMapper on MovieRow {
  Movie toDomain() => Movie(
    tmdbID: tmdbId,
    title: title,
    year: releaseDate,
    poster: posterPath,
  );
  MovieDetails toDetails() => MovieDetails(
    title: title,
    releaseDate: releaseDate,
    rated: rated,
    genres: genres.split(','),
    overview: overview,
    belongsToCollection: collectionId != null && collectionName != null
        ? Collection(
            id: collectionId!,
            name: collectionName!,
            posterPath: collectionPosterPath,
            backdropPath: collectionBackdropPath,
          )
        : null,
    imdbId: imdbId,
    runtime: runtime,
    status: status,
    originalLanguage: originalLanguage,
    tmdbID: tmdbId,
    year: releaseDate,
    poster: posterPath,
  );
}

extension MovieDetailsCompanionMapper on MovieDetails {
  MoviesCompanion toCompanion() => MoviesCompanion(
    tmdbId: Value(tmdbID),
    title: Value(title),
    overview: Value(overview),
    releaseDate: Value(releaseDate),
    posterPath: Value(poster),
    rated: Value(rated),
    runtime: Value(runtime),
    status: Value(status),
    originalLanguage: Value(originalLanguage),
    imdbId: Value(imdbId),
    genres: Value(genres.join(',')),
    collectionId: Value(belongsToCollection?.id),
    collectionName: Value(belongsToCollection?.name),
    collectionPosterPath: Value(belongsToCollection?.posterPath),
    collectionBackdropPath: Value(belongsToCollection?.backdropPath),
    fetchedAt: Value(DateTime.now()),
  );
}
