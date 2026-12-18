import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myst/data/services/local/database.dart';
import 'package:myst/data/services/local/movie_row_mapper.dart';
import 'package:myst/domain/models/movie_detail.dart';

void main() {
  test('favorites store unique TMDb IDs separately from movie rows', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);

    await database.moviesDao.addFavorite(42);
    await database.moviesDao.addFavorite(42);

    expect(await database.moviesDao.getFavoriteTmdbIds(), [42]);
    expect(await database.moviesDao.isFavorite(42), isTrue);
    expect(await database.moviesDao.findByTmdbId(42), isNull);

    await database.moviesDao.removeFavorite(42);
    expect(await database.moviesDao.getFavoriteTmdbIds(), isEmpty);
  });

  test('movie collection survives a database round trip', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);

    final details = MovieDetails(
      tmdbID: 1,
      title: 'Movie',
      year: '2024',
      releaseDate: '2024-01-01',
      rated: '8.0',
      genres: const ['Drama'],
      overview: 'A story',
      belongsToCollection: Collection(
        id: 10,
        name: 'Movie Collection',
        posterPath: '/poster.jpg',
        backdropPath: '/backdrop.jpg',
      ),
      imdbId: 'tt0000001',
      runtime: 120,
      status: 'Released',
      originalLanguage: 'en',
      poster: '/movie.jpg',
    );

    await database.moviesDao.upsert(details.toCompanion());
    final row = await database.moviesDao.findByTmdbId(details.tmdbID);
    final restored = row!.toDetails();

    expect(restored.belongsToCollection?.id, 10);
    expect(restored.belongsToCollection?.name, 'Movie Collection');
    expect(restored.belongsToCollection?.posterPath, '/poster.jpg');
    expect(restored.belongsToCollection?.backdropPath, '/backdrop.jpg');

    final standaloneMovie = MovieDetails(
      tmdbID: 2,
      title: 'Standalone',
      year: '2023',
      releaseDate: '2023-01-01',
      rated: '7.0',
      genres: const ['Comedy'],
      overview: 'A separate story',
      belongsToCollection: null,
      imdbId: 'tt0000002',
      runtime: 90,
      status: 'Released',
      originalLanguage: 'en',
    );

    await database.moviesDao.upsert(standaloneMovie.toCompanion());
    final standaloneRow = await database.moviesDao.findByTmdbId(2);
    expect(standaloneRow!.toDetails().belongsToCollection, isNull);
  });
}
