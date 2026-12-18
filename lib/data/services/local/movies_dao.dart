import 'package:drift/drift.dart';
import 'package:myst/data/services/local/database.dart';
import 'package:myst/data/services/local/tables.dart';

part 'movies_dao.g.dart';

@DriftAccessor(tables: [Movies])
class MoviesDao extends DatabaseAccessor<AppDatabase> with _$MoviesDaoMixin {
  MoviesDao(super.db);
  Future<MovieRow?> findByTmdbId(int id) => (select(movies)..where((tbl) => tbl.tmdbId.equals(id))).getSingleOrNull();
  Future<void> upsert(MoviesCompanion movie) => (into(movies).insertOnConflictUpdate(movie));
}