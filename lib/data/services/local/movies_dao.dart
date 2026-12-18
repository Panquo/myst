import 'package:drift/drift.dart';
import 'package:myst/data/services/local/database.dart';
import 'package:myst/data/services/local/tables.dart';

part 'movies_dao.g.dart';

@DriftAccessor(tables: [Movies, Favorites])
class MoviesDao extends DatabaseAccessor<AppDatabase> with _$MoviesDaoMixin {
  MoviesDao(super.db);

  Future<MovieRow?> findByTmdbId(int id) =>
      (select(movies)..where((tbl) => tbl.tmdbId.equals(id))).getSingleOrNull();

  Future<void> upsert(MoviesCompanion movie) =>
      into(movies).insertOnConflictUpdate(movie);

  Future<bool> isFavorite(int tmdbId) async =>
      await (select(
        favorites,
      )..where((row) => row.tmdbId.equals(tmdbId))).getSingleOrNull() !=
      null;

  Future<void> addFavorite(int tmdbId) =>
      into(favorites)
          .insertOnConflictUpdate(FavoritesCompanion(tmdbId: Value(tmdbId)));

  Future<void> removeFavorite(int tmdbId) =>
      (delete(favorites)..where((row) => row.tmdbId.equals(tmdbId))).go();

  Future<List<int>> getFavoriteTmdbIds() async =>
      (await select(favorites).get()).map((row) => row.tmdbId).toList();
}
