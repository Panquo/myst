import 'package:drift/drift.dart';

@DataClassName('MovieRow')
class Movies extends Table {
  IntColumn get tmdbId => integer()();
  TextColumn get title => text().withLength(min: 1, max: 255)();
  TextColumn get overview => text()();
  TextColumn get releaseDate => text()();
  TextColumn get posterPath => text().nullable()();
  TextColumn get rated => text()();
  IntColumn get runtime => integer()();
  TextColumn get status => text()();
  TextColumn get originalLanguage => text()();
  TextColumn get imdbId => text()();
  TextColumn get genres => text()();
  IntColumn get collectionId => integer().nullable()();
  TextColumn get collectionName => text().nullable()();
  TextColumn get collectionPosterPath => text().nullable()();
  TextColumn get collectionBackdropPath => text().nullable()();
  DateTimeColumn get fetchedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  @override
  Set<Column> get primaryKey => {tmdbId};
}

class Favorites extends Table {
  IntColumn get tmdbId => integer()();

  @override
  Set<Column> get primaryKey => {tmdbId};
}
