// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $MoviesTable extends Movies with TableInfo<$MoviesTable, MovieRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MoviesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tmdbIdMeta = const VerificationMeta('tmdbId');
  @override
  late final GeneratedColumn<int> tmdbId = GeneratedColumn<int>(
    'tmdb_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 255,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _overviewMeta = const VerificationMeta(
    'overview',
  );
  @override
  late final GeneratedColumn<String> overview = GeneratedColumn<String>(
    'overview',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _releaseDateMeta = const VerificationMeta(
    'releaseDate',
  );
  @override
  late final GeneratedColumn<String> releaseDate = GeneratedColumn<String>(
    'release_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _posterPathMeta = const VerificationMeta(
    'posterPath',
  );
  @override
  late final GeneratedColumn<String> posterPath = GeneratedColumn<String>(
    'poster_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratedMeta = const VerificationMeta('rated');
  @override
  late final GeneratedColumn<String> rated = GeneratedColumn<String>(
    'rated',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _runtimeMeta = const VerificationMeta(
    'runtime',
  );
  @override
  late final GeneratedColumn<int> runtime = GeneratedColumn<int>(
    'runtime',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originalLanguageMeta = const VerificationMeta(
    'originalLanguage',
  );
  @override
  late final GeneratedColumn<String> originalLanguage = GeneratedColumn<String>(
    'original_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imdbIdMeta = const VerificationMeta('imdbId');
  @override
  late final GeneratedColumn<String> imdbId = GeneratedColumn<String>(
    'imdb_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _genresMeta = const VerificationMeta('genres');
  @override
  late final GeneratedColumn<String> genres = GeneratedColumn<String>(
    'genres',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _collectionIdMeta = const VerificationMeta(
    'collectionId',
  );
  @override
  late final GeneratedColumn<int> collectionId = GeneratedColumn<int>(
    'collection_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _collectionNameMeta = const VerificationMeta(
    'collectionName',
  );
  @override
  late final GeneratedColumn<String> collectionName = GeneratedColumn<String>(
    'collection_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _collectionPosterPathMeta =
      const VerificationMeta('collectionPosterPath');
  @override
  late final GeneratedColumn<String> collectionPosterPath =
      GeneratedColumn<String>(
        'collection_poster_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _collectionBackdropPathMeta =
      const VerificationMeta('collectionBackdropPath');
  @override
  late final GeneratedColumn<String> collectionBackdropPath =
      GeneratedColumn<String>(
        'collection_backdrop_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _fetchedAtMeta = const VerificationMeta(
    'fetchedAt',
  );
  @override
  late final GeneratedColumn<DateTime> fetchedAt = GeneratedColumn<DateTime>(
    'fetched_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    tmdbId,
    title,
    overview,
    releaseDate,
    posterPath,
    rated,
    runtime,
    status,
    originalLanguage,
    imdbId,
    genres,
    collectionId,
    collectionName,
    collectionPosterPath,
    collectionBackdropPath,
    fetchedAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movies';
  @override
  VerificationContext validateIntegrity(
    Insertable<MovieRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('tmdb_id')) {
      context.handle(
        _tmdbIdMeta,
        tmdbId.isAcceptableOrUnknown(data['tmdb_id']!, _tmdbIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('overview')) {
      context.handle(
        _overviewMeta,
        overview.isAcceptableOrUnknown(data['overview']!, _overviewMeta),
      );
    } else if (isInserting) {
      context.missing(_overviewMeta);
    }
    if (data.containsKey('release_date')) {
      context.handle(
        _releaseDateMeta,
        releaseDate.isAcceptableOrUnknown(
          data['release_date']!,
          _releaseDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_releaseDateMeta);
    }
    if (data.containsKey('poster_path')) {
      context.handle(
        _posterPathMeta,
        posterPath.isAcceptableOrUnknown(data['poster_path']!, _posterPathMeta),
      );
    }
    if (data.containsKey('rated')) {
      context.handle(
        _ratedMeta,
        rated.isAcceptableOrUnknown(data['rated']!, _ratedMeta),
      );
    } else if (isInserting) {
      context.missing(_ratedMeta);
    }
    if (data.containsKey('runtime')) {
      context.handle(
        _runtimeMeta,
        runtime.isAcceptableOrUnknown(data['runtime']!, _runtimeMeta),
      );
    } else if (isInserting) {
      context.missing(_runtimeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('original_language')) {
      context.handle(
        _originalLanguageMeta,
        originalLanguage.isAcceptableOrUnknown(
          data['original_language']!,
          _originalLanguageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originalLanguageMeta);
    }
    if (data.containsKey('imdb_id')) {
      context.handle(
        _imdbIdMeta,
        imdbId.isAcceptableOrUnknown(data['imdb_id']!, _imdbIdMeta),
      );
    } else if (isInserting) {
      context.missing(_imdbIdMeta);
    }
    if (data.containsKey('genres')) {
      context.handle(
        _genresMeta,
        genres.isAcceptableOrUnknown(data['genres']!, _genresMeta),
      );
    } else if (isInserting) {
      context.missing(_genresMeta);
    }
    if (data.containsKey('collection_id')) {
      context.handle(
        _collectionIdMeta,
        collectionId.isAcceptableOrUnknown(
          data['collection_id']!,
          _collectionIdMeta,
        ),
      );
    }
    if (data.containsKey('collection_name')) {
      context.handle(
        _collectionNameMeta,
        collectionName.isAcceptableOrUnknown(
          data['collection_name']!,
          _collectionNameMeta,
        ),
      );
    }
    if (data.containsKey('collection_poster_path')) {
      context.handle(
        _collectionPosterPathMeta,
        collectionPosterPath.isAcceptableOrUnknown(
          data['collection_poster_path']!,
          _collectionPosterPathMeta,
        ),
      );
    }
    if (data.containsKey('collection_backdrop_path')) {
      context.handle(
        _collectionBackdropPathMeta,
        collectionBackdropPath.isAcceptableOrUnknown(
          data['collection_backdrop_path']!,
          _collectionBackdropPathMeta,
        ),
      );
    }
    if (data.containsKey('fetched_at')) {
      context.handle(
        _fetchedAtMeta,
        fetchedAt.isAcceptableOrUnknown(data['fetched_at']!, _fetchedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tmdbId};
  @override
  MovieRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MovieRow(
      tmdbId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tmdb_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      overview: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}overview'],
      )!,
      releaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}release_date'],
      )!,
      posterPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}poster_path'],
      ),
      rated: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rated'],
      )!,
      runtime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}runtime'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      originalLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_language'],
      )!,
      imdbId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}imdb_id'],
      )!,
      genres: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}genres'],
      )!,
      collectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}collection_id'],
      ),
      collectionName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collection_name'],
      ),
      collectionPosterPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collection_poster_path'],
      ),
      collectionBackdropPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collection_backdrop_path'],
      ),
      fetchedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fetched_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
    );
  }

  @override
  $MoviesTable createAlias(String alias) {
    return $MoviesTable(attachedDatabase, alias);
  }
}

class MovieRow extends DataClass implements Insertable<MovieRow> {
  final int tmdbId;
  final String title;
  final String overview;
  final String releaseDate;
  final String? posterPath;
  final String rated;
  final int runtime;
  final String status;
  final String originalLanguage;
  final String imdbId;
  final String genres;
  final int? collectionId;
  final String? collectionName;
  final String? collectionPosterPath;
  final String? collectionBackdropPath;
  final DateTime? fetchedAt;
  final DateTime? createdAt;
  const MovieRow({
    required this.tmdbId,
    required this.title,
    required this.overview,
    required this.releaseDate,
    this.posterPath,
    required this.rated,
    required this.runtime,
    required this.status,
    required this.originalLanguage,
    required this.imdbId,
    required this.genres,
    this.collectionId,
    this.collectionName,
    this.collectionPosterPath,
    this.collectionBackdropPath,
    this.fetchedAt,
    this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['tmdb_id'] = Variable<int>(tmdbId);
    map['title'] = Variable<String>(title);
    map['overview'] = Variable<String>(overview);
    map['release_date'] = Variable<String>(releaseDate);
    if (!nullToAbsent || posterPath != null) {
      map['poster_path'] = Variable<String>(posterPath);
    }
    map['rated'] = Variable<String>(rated);
    map['runtime'] = Variable<int>(runtime);
    map['status'] = Variable<String>(status);
    map['original_language'] = Variable<String>(originalLanguage);
    map['imdb_id'] = Variable<String>(imdbId);
    map['genres'] = Variable<String>(genres);
    if (!nullToAbsent || collectionId != null) {
      map['collection_id'] = Variable<int>(collectionId);
    }
    if (!nullToAbsent || collectionName != null) {
      map['collection_name'] = Variable<String>(collectionName);
    }
    if (!nullToAbsent || collectionPosterPath != null) {
      map['collection_poster_path'] = Variable<String>(collectionPosterPath);
    }
    if (!nullToAbsent || collectionBackdropPath != null) {
      map['collection_backdrop_path'] = Variable<String>(
        collectionBackdropPath,
      );
    }
    if (!nullToAbsent || fetchedAt != null) {
      map['fetched_at'] = Variable<DateTime>(fetchedAt);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    return map;
  }

  MoviesCompanion toCompanion(bool nullToAbsent) {
    return MoviesCompanion(
      tmdbId: Value(tmdbId),
      title: Value(title),
      overview: Value(overview),
      releaseDate: Value(releaseDate),
      posterPath: posterPath == null && nullToAbsent
          ? const Value.absent()
          : Value(posterPath),
      rated: Value(rated),
      runtime: Value(runtime),
      status: Value(status),
      originalLanguage: Value(originalLanguage),
      imdbId: Value(imdbId),
      genres: Value(genres),
      collectionId: collectionId == null && nullToAbsent
          ? const Value.absent()
          : Value(collectionId),
      collectionName: collectionName == null && nullToAbsent
          ? const Value.absent()
          : Value(collectionName),
      collectionPosterPath: collectionPosterPath == null && nullToAbsent
          ? const Value.absent()
          : Value(collectionPosterPath),
      collectionBackdropPath: collectionBackdropPath == null && nullToAbsent
          ? const Value.absent()
          : Value(collectionBackdropPath),
      fetchedAt: fetchedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(fetchedAt),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
    );
  }

  factory MovieRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MovieRow(
      tmdbId: serializer.fromJson<int>(json['tmdbId']),
      title: serializer.fromJson<String>(json['title']),
      overview: serializer.fromJson<String>(json['overview']),
      releaseDate: serializer.fromJson<String>(json['releaseDate']),
      posterPath: serializer.fromJson<String?>(json['posterPath']),
      rated: serializer.fromJson<String>(json['rated']),
      runtime: serializer.fromJson<int>(json['runtime']),
      status: serializer.fromJson<String>(json['status']),
      originalLanguage: serializer.fromJson<String>(json['originalLanguage']),
      imdbId: serializer.fromJson<String>(json['imdbId']),
      genres: serializer.fromJson<String>(json['genres']),
      collectionId: serializer.fromJson<int?>(json['collectionId']),
      collectionName: serializer.fromJson<String?>(json['collectionName']),
      collectionPosterPath: serializer.fromJson<String?>(
        json['collectionPosterPath'],
      ),
      collectionBackdropPath: serializer.fromJson<String?>(
        json['collectionBackdropPath'],
      ),
      fetchedAt: serializer.fromJson<DateTime?>(json['fetchedAt']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'tmdbId': serializer.toJson<int>(tmdbId),
      'title': serializer.toJson<String>(title),
      'overview': serializer.toJson<String>(overview),
      'releaseDate': serializer.toJson<String>(releaseDate),
      'posterPath': serializer.toJson<String?>(posterPath),
      'rated': serializer.toJson<String>(rated),
      'runtime': serializer.toJson<int>(runtime),
      'status': serializer.toJson<String>(status),
      'originalLanguage': serializer.toJson<String>(originalLanguage),
      'imdbId': serializer.toJson<String>(imdbId),
      'genres': serializer.toJson<String>(genres),
      'collectionId': serializer.toJson<int?>(collectionId),
      'collectionName': serializer.toJson<String?>(collectionName),
      'collectionPosterPath': serializer.toJson<String?>(collectionPosterPath),
      'collectionBackdropPath': serializer.toJson<String?>(
        collectionBackdropPath,
      ),
      'fetchedAt': serializer.toJson<DateTime?>(fetchedAt),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
    };
  }

  MovieRow copyWith({
    int? tmdbId,
    String? title,
    String? overview,
    String? releaseDate,
    Value<String?> posterPath = const Value.absent(),
    String? rated,
    int? runtime,
    String? status,
    String? originalLanguage,
    String? imdbId,
    String? genres,
    Value<int?> collectionId = const Value.absent(),
    Value<String?> collectionName = const Value.absent(),
    Value<String?> collectionPosterPath = const Value.absent(),
    Value<String?> collectionBackdropPath = const Value.absent(),
    Value<DateTime?> fetchedAt = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
  }) => MovieRow(
    tmdbId: tmdbId ?? this.tmdbId,
    title: title ?? this.title,
    overview: overview ?? this.overview,
    releaseDate: releaseDate ?? this.releaseDate,
    posterPath: posterPath.present ? posterPath.value : this.posterPath,
    rated: rated ?? this.rated,
    runtime: runtime ?? this.runtime,
    status: status ?? this.status,
    originalLanguage: originalLanguage ?? this.originalLanguage,
    imdbId: imdbId ?? this.imdbId,
    genres: genres ?? this.genres,
    collectionId: collectionId.present ? collectionId.value : this.collectionId,
    collectionName: collectionName.present
        ? collectionName.value
        : this.collectionName,
    collectionPosterPath: collectionPosterPath.present
        ? collectionPosterPath.value
        : this.collectionPosterPath,
    collectionBackdropPath: collectionBackdropPath.present
        ? collectionBackdropPath.value
        : this.collectionBackdropPath,
    fetchedAt: fetchedAt.present ? fetchedAt.value : this.fetchedAt,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
  );
  MovieRow copyWithCompanion(MoviesCompanion data) {
    return MovieRow(
      tmdbId: data.tmdbId.present ? data.tmdbId.value : this.tmdbId,
      title: data.title.present ? data.title.value : this.title,
      overview: data.overview.present ? data.overview.value : this.overview,
      releaseDate: data.releaseDate.present
          ? data.releaseDate.value
          : this.releaseDate,
      posterPath: data.posterPath.present
          ? data.posterPath.value
          : this.posterPath,
      rated: data.rated.present ? data.rated.value : this.rated,
      runtime: data.runtime.present ? data.runtime.value : this.runtime,
      status: data.status.present ? data.status.value : this.status,
      originalLanguage: data.originalLanguage.present
          ? data.originalLanguage.value
          : this.originalLanguage,
      imdbId: data.imdbId.present ? data.imdbId.value : this.imdbId,
      genres: data.genres.present ? data.genres.value : this.genres,
      collectionId: data.collectionId.present
          ? data.collectionId.value
          : this.collectionId,
      collectionName: data.collectionName.present
          ? data.collectionName.value
          : this.collectionName,
      collectionPosterPath: data.collectionPosterPath.present
          ? data.collectionPosterPath.value
          : this.collectionPosterPath,
      collectionBackdropPath: data.collectionBackdropPath.present
          ? data.collectionBackdropPath.value
          : this.collectionBackdropPath,
      fetchedAt: data.fetchedAt.present ? data.fetchedAt.value : this.fetchedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MovieRow(')
          ..write('tmdbId: $tmdbId, ')
          ..write('title: $title, ')
          ..write('overview: $overview, ')
          ..write('releaseDate: $releaseDate, ')
          ..write('posterPath: $posterPath, ')
          ..write('rated: $rated, ')
          ..write('runtime: $runtime, ')
          ..write('status: $status, ')
          ..write('originalLanguage: $originalLanguage, ')
          ..write('imdbId: $imdbId, ')
          ..write('genres: $genres, ')
          ..write('collectionId: $collectionId, ')
          ..write('collectionName: $collectionName, ')
          ..write('collectionPosterPath: $collectionPosterPath, ')
          ..write('collectionBackdropPath: $collectionBackdropPath, ')
          ..write('fetchedAt: $fetchedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    tmdbId,
    title,
    overview,
    releaseDate,
    posterPath,
    rated,
    runtime,
    status,
    originalLanguage,
    imdbId,
    genres,
    collectionId,
    collectionName,
    collectionPosterPath,
    collectionBackdropPath,
    fetchedAt,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MovieRow &&
          other.tmdbId == this.tmdbId &&
          other.title == this.title &&
          other.overview == this.overview &&
          other.releaseDate == this.releaseDate &&
          other.posterPath == this.posterPath &&
          other.rated == this.rated &&
          other.runtime == this.runtime &&
          other.status == this.status &&
          other.originalLanguage == this.originalLanguage &&
          other.imdbId == this.imdbId &&
          other.genres == this.genres &&
          other.collectionId == this.collectionId &&
          other.collectionName == this.collectionName &&
          other.collectionPosterPath == this.collectionPosterPath &&
          other.collectionBackdropPath == this.collectionBackdropPath &&
          other.fetchedAt == this.fetchedAt &&
          other.createdAt == this.createdAt);
}

class MoviesCompanion extends UpdateCompanion<MovieRow> {
  final Value<int> tmdbId;
  final Value<String> title;
  final Value<String> overview;
  final Value<String> releaseDate;
  final Value<String?> posterPath;
  final Value<String> rated;
  final Value<int> runtime;
  final Value<String> status;
  final Value<String> originalLanguage;
  final Value<String> imdbId;
  final Value<String> genres;
  final Value<int?> collectionId;
  final Value<String?> collectionName;
  final Value<String?> collectionPosterPath;
  final Value<String?> collectionBackdropPath;
  final Value<DateTime?> fetchedAt;
  final Value<DateTime?> createdAt;
  const MoviesCompanion({
    this.tmdbId = const Value.absent(),
    this.title = const Value.absent(),
    this.overview = const Value.absent(),
    this.releaseDate = const Value.absent(),
    this.posterPath = const Value.absent(),
    this.rated = const Value.absent(),
    this.runtime = const Value.absent(),
    this.status = const Value.absent(),
    this.originalLanguage = const Value.absent(),
    this.imdbId = const Value.absent(),
    this.genres = const Value.absent(),
    this.collectionId = const Value.absent(),
    this.collectionName = const Value.absent(),
    this.collectionPosterPath = const Value.absent(),
    this.collectionBackdropPath = const Value.absent(),
    this.fetchedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MoviesCompanion.insert({
    this.tmdbId = const Value.absent(),
    required String title,
    required String overview,
    required String releaseDate,
    this.posterPath = const Value.absent(),
    required String rated,
    required int runtime,
    required String status,
    required String originalLanguage,
    required String imdbId,
    required String genres,
    this.collectionId = const Value.absent(),
    this.collectionName = const Value.absent(),
    this.collectionPosterPath = const Value.absent(),
    this.collectionBackdropPath = const Value.absent(),
    this.fetchedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : title = Value(title),
       overview = Value(overview),
       releaseDate = Value(releaseDate),
       rated = Value(rated),
       runtime = Value(runtime),
       status = Value(status),
       originalLanguage = Value(originalLanguage),
       imdbId = Value(imdbId),
       genres = Value(genres);
  static Insertable<MovieRow> custom({
    Expression<int>? tmdbId,
    Expression<String>? title,
    Expression<String>? overview,
    Expression<String>? releaseDate,
    Expression<String>? posterPath,
    Expression<String>? rated,
    Expression<int>? runtime,
    Expression<String>? status,
    Expression<String>? originalLanguage,
    Expression<String>? imdbId,
    Expression<String>? genres,
    Expression<int>? collectionId,
    Expression<String>? collectionName,
    Expression<String>? collectionPosterPath,
    Expression<String>? collectionBackdropPath,
    Expression<DateTime>? fetchedAt,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (tmdbId != null) 'tmdb_id': tmdbId,
      if (title != null) 'title': title,
      if (overview != null) 'overview': overview,
      if (releaseDate != null) 'release_date': releaseDate,
      if (posterPath != null) 'poster_path': posterPath,
      if (rated != null) 'rated': rated,
      if (runtime != null) 'runtime': runtime,
      if (status != null) 'status': status,
      if (originalLanguage != null) 'original_language': originalLanguage,
      if (imdbId != null) 'imdb_id': imdbId,
      if (genres != null) 'genres': genres,
      if (collectionId != null) 'collection_id': collectionId,
      if (collectionName != null) 'collection_name': collectionName,
      if (collectionPosterPath != null)
        'collection_poster_path': collectionPosterPath,
      if (collectionBackdropPath != null)
        'collection_backdrop_path': collectionBackdropPath,
      if (fetchedAt != null) 'fetched_at': fetchedAt,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MoviesCompanion copyWith({
    Value<int>? tmdbId,
    Value<String>? title,
    Value<String>? overview,
    Value<String>? releaseDate,
    Value<String?>? posterPath,
    Value<String>? rated,
    Value<int>? runtime,
    Value<String>? status,
    Value<String>? originalLanguage,
    Value<String>? imdbId,
    Value<String>? genres,
    Value<int?>? collectionId,
    Value<String?>? collectionName,
    Value<String?>? collectionPosterPath,
    Value<String?>? collectionBackdropPath,
    Value<DateTime?>? fetchedAt,
    Value<DateTime?>? createdAt,
  }) {
    return MoviesCompanion(
      tmdbId: tmdbId ?? this.tmdbId,
      title: title ?? this.title,
      overview: overview ?? this.overview,
      releaseDate: releaseDate ?? this.releaseDate,
      posterPath: posterPath ?? this.posterPath,
      rated: rated ?? this.rated,
      runtime: runtime ?? this.runtime,
      status: status ?? this.status,
      originalLanguage: originalLanguage ?? this.originalLanguage,
      imdbId: imdbId ?? this.imdbId,
      genres: genres ?? this.genres,
      collectionId: collectionId ?? this.collectionId,
      collectionName: collectionName ?? this.collectionName,
      collectionPosterPath: collectionPosterPath ?? this.collectionPosterPath,
      collectionBackdropPath:
          collectionBackdropPath ?? this.collectionBackdropPath,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (tmdbId.present) {
      map['tmdb_id'] = Variable<int>(tmdbId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (overview.present) {
      map['overview'] = Variable<String>(overview.value);
    }
    if (releaseDate.present) {
      map['release_date'] = Variable<String>(releaseDate.value);
    }
    if (posterPath.present) {
      map['poster_path'] = Variable<String>(posterPath.value);
    }
    if (rated.present) {
      map['rated'] = Variable<String>(rated.value);
    }
    if (runtime.present) {
      map['runtime'] = Variable<int>(runtime.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (originalLanguage.present) {
      map['original_language'] = Variable<String>(originalLanguage.value);
    }
    if (imdbId.present) {
      map['imdb_id'] = Variable<String>(imdbId.value);
    }
    if (genres.present) {
      map['genres'] = Variable<String>(genres.value);
    }
    if (collectionId.present) {
      map['collection_id'] = Variable<int>(collectionId.value);
    }
    if (collectionName.present) {
      map['collection_name'] = Variable<String>(collectionName.value);
    }
    if (collectionPosterPath.present) {
      map['collection_poster_path'] = Variable<String>(
        collectionPosterPath.value,
      );
    }
    if (collectionBackdropPath.present) {
      map['collection_backdrop_path'] = Variable<String>(
        collectionBackdropPath.value,
      );
    }
    if (fetchedAt.present) {
      map['fetched_at'] = Variable<DateTime>(fetchedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MoviesCompanion(')
          ..write('tmdbId: $tmdbId, ')
          ..write('title: $title, ')
          ..write('overview: $overview, ')
          ..write('releaseDate: $releaseDate, ')
          ..write('posterPath: $posterPath, ')
          ..write('rated: $rated, ')
          ..write('runtime: $runtime, ')
          ..write('status: $status, ')
          ..write('originalLanguage: $originalLanguage, ')
          ..write('imdbId: $imdbId, ')
          ..write('genres: $genres, ')
          ..write('collectionId: $collectionId, ')
          ..write('collectionName: $collectionName, ')
          ..write('collectionPosterPath: $collectionPosterPath, ')
          ..write('collectionBackdropPath: $collectionBackdropPath, ')
          ..write('fetchedAt: $fetchedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FavoritesTable extends Favorites
    with TableInfo<$FavoritesTable, Favorite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoritesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tmdbIdMeta = const VerificationMeta('tmdbId');
  @override
  late final GeneratedColumn<int> tmdbId = GeneratedColumn<int>(
    'tmdb_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [tmdbId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorites';
  @override
  VerificationContext validateIntegrity(
    Insertable<Favorite> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('tmdb_id')) {
      context.handle(
        _tmdbIdMeta,
        tmdbId.isAcceptableOrUnknown(data['tmdb_id']!, _tmdbIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tmdbId};
  @override
  Favorite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Favorite(
      tmdbId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tmdb_id'],
      )!,
    );
  }

  @override
  $FavoritesTable createAlias(String alias) {
    return $FavoritesTable(attachedDatabase, alias);
  }
}

class Favorite extends DataClass implements Insertable<Favorite> {
  final int tmdbId;
  const Favorite({required this.tmdbId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['tmdb_id'] = Variable<int>(tmdbId);
    return map;
  }

  FavoritesCompanion toCompanion(bool nullToAbsent) {
    return FavoritesCompanion(tmdbId: Value(tmdbId));
  }

  factory Favorite.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Favorite(tmdbId: serializer.fromJson<int>(json['tmdbId']));
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{'tmdbId': serializer.toJson<int>(tmdbId)};
  }

  Favorite copyWith({int? tmdbId}) => Favorite(tmdbId: tmdbId ?? this.tmdbId);
  Favorite copyWithCompanion(FavoritesCompanion data) {
    return Favorite(
      tmdbId: data.tmdbId.present ? data.tmdbId.value : this.tmdbId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Favorite(')
          ..write('tmdbId: $tmdbId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => tmdbId.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Favorite && other.tmdbId == this.tmdbId);
}

class FavoritesCompanion extends UpdateCompanion<Favorite> {
  final Value<int> tmdbId;
  const FavoritesCompanion({this.tmdbId = const Value.absent()});
  FavoritesCompanion.insert({this.tmdbId = const Value.absent()});
  static Insertable<Favorite> custom({Expression<int>? tmdbId}) {
    return RawValuesInsertable({if (tmdbId != null) 'tmdb_id': tmdbId});
  }

  FavoritesCompanion copyWith({Value<int>? tmdbId}) {
    return FavoritesCompanion(tmdbId: tmdbId ?? this.tmdbId);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (tmdbId.present) {
      map['tmdb_id'] = Variable<int>(tmdbId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoritesCompanion(')
          ..write('tmdbId: $tmdbId')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MoviesTable movies = $MoviesTable(this);
  late final $FavoritesTable favorites = $FavoritesTable(this);
  late final MoviesDao moviesDao = MoviesDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [movies, favorites];
}

typedef $$MoviesTableCreateCompanionBuilder = MoviesCompanion Function({
  Value<int> tmdbId,
  required String title,
  required String overview,
  required String releaseDate,
  Value<String?> posterPath,
  required String rated,
  required int runtime,
  required String status,
  required String originalLanguage,
  required String imdbId,
  required String genres,
  Value<int?> collectionId,
  Value<String?> collectionName,
  Value<String?> collectionPosterPath,
  Value<String?> collectionBackdropPath,
  Value<DateTime?> fetchedAt,
  Value<DateTime?> createdAt,
});
typedef $$MoviesTableUpdateCompanionBuilder = MoviesCompanion Function({
  Value<int> tmdbId,
  Value<String> title,
  Value<String> overview,
  Value<String> releaseDate,
  Value<String?> posterPath,
  Value<String> rated,
  Value<int> runtime,
  Value<String> status,
  Value<String> originalLanguage,
  Value<String> imdbId,
  Value<String> genres,
  Value<int?> collectionId,
  Value<String?> collectionName,
  Value<String?> collectionPosterPath,
  Value<String?> collectionBackdropPath,
  Value<DateTime?> fetchedAt,
  Value<DateTime?> createdAt,
});

class $$MoviesTableFilterComposer
    extends Composer<_$AppDatabase, $MoviesTable> {
  $$MoviesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get tmdbId => $composableBuilder(
    column: $table.tmdbId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get overview => $composableBuilder(
    column: $table.overview,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get releaseDate => $composableBuilder(
    column: $table.releaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get posterPath => $composableBuilder(
    column: $table.posterPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rated => $composableBuilder(
    column: $table.rated,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get runtime => $composableBuilder(
    column: $table.runtime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalLanguage => $composableBuilder(
    column: $table.originalLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imdbId => $composableBuilder(
    column: $table.imdbId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genres => $composableBuilder(
    column: $table.genres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get collectionId => $composableBuilder(
    column: $table.collectionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get collectionName => $composableBuilder(
    column: $table.collectionName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get collectionPosterPath => $composableBuilder(
    column: $table.collectionPosterPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get collectionBackdropPath => $composableBuilder(
    column: $table.collectionBackdropPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MoviesTableOrderingComposer
    extends Composer<_$AppDatabase, $MoviesTable> {
  $$MoviesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get tmdbId => $composableBuilder(
    column: $table.tmdbId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get overview => $composableBuilder(
    column: $table.overview,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get releaseDate => $composableBuilder(
    column: $table.releaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get posterPath => $composableBuilder(
    column: $table.posterPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rated => $composableBuilder(
    column: $table.rated,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get runtime => $composableBuilder(
    column: $table.runtime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalLanguage => $composableBuilder(
    column: $table.originalLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imdbId => $composableBuilder(
    column: $table.imdbId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genres => $composableBuilder(
    column: $table.genres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get collectionId => $composableBuilder(
    column: $table.collectionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get collectionName => $composableBuilder(
    column: $table.collectionName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get collectionPosterPath => $composableBuilder(
    column: $table.collectionPosterPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get collectionBackdropPath => $composableBuilder(
    column: $table.collectionBackdropPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MoviesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MoviesTable> {
  $$MoviesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get tmdbId =>
      $composableBuilder(column: $table.tmdbId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get overview =>
      $composableBuilder(column: $table.overview, builder: (column) => column);

  GeneratedColumn<String> get releaseDate => $composableBuilder(
    column: $table.releaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get posterPath => $composableBuilder(
    column: $table.posterPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rated =>
      $composableBuilder(column: $table.rated, builder: (column) => column);

  GeneratedColumn<int> get runtime =>
      $composableBuilder(column: $table.runtime, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get originalLanguage => $composableBuilder(
    column: $table.originalLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imdbId =>
      $composableBuilder(column: $table.imdbId, builder: (column) => column);

  GeneratedColumn<String> get genres =>
      $composableBuilder(column: $table.genres, builder: (column) => column);

  GeneratedColumn<int> get collectionId => $composableBuilder(
    column: $table.collectionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get collectionName => $composableBuilder(
    column: $table.collectionName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get collectionPosterPath => $composableBuilder(
    column: $table.collectionPosterPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get collectionBackdropPath => $composableBuilder(
    column: $table.collectionBackdropPath,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fetchedAt =>
      $composableBuilder(column: $table.fetchedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$MoviesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MoviesTable,
          MovieRow,
          $$MoviesTableFilterComposer,
          $$MoviesTableOrderingComposer,
          $$MoviesTableAnnotationComposer,
          $$MoviesTableCreateCompanionBuilder,
          $$MoviesTableUpdateCompanionBuilder,
          (MovieRow, BaseReferences<_$AppDatabase, $MoviesTable, MovieRow>),
          MovieRow,
          PrefetchHooks Function()
        > {
  $$MoviesTableTableManager(_$AppDatabase db, $MoviesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MoviesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MoviesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MoviesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> tmdbId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> overview = const Value.absent(),
                Value<String> releaseDate = const Value.absent(),
                Value<String?> posterPath = const Value.absent(),
                Value<String> rated = const Value.absent(),
                Value<int> runtime = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> originalLanguage = const Value.absent(),
                Value<String> imdbId = const Value.absent(),
                Value<String> genres = const Value.absent(),
                Value<int?> collectionId = const Value.absent(),
                Value<String?> collectionName = const Value.absent(),
                Value<String?> collectionPosterPath = const Value.absent(),
                Value<String?> collectionBackdropPath = const Value.absent(),
                Value<DateTime?> fetchedAt = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
              }) => MoviesCompanion(
                tmdbId: tmdbId,
                title: title,
                overview: overview,
                releaseDate: releaseDate,
                posterPath: posterPath,
                rated: rated,
                runtime: runtime,
                status: status,
                originalLanguage: originalLanguage,
                imdbId: imdbId,
                genres: genres,
                collectionId: collectionId,
                collectionName: collectionName,
                collectionPosterPath: collectionPosterPath,
                collectionBackdropPath: collectionBackdropPath,
                fetchedAt: fetchedAt,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> tmdbId = const Value.absent(),
                required String title,
                required String overview,
                required String releaseDate,
                Value<String?> posterPath = const Value.absent(),
                required String rated,
                required int runtime,
                required String status,
                required String originalLanguage,
                required String imdbId,
                required String genres,
                Value<int?> collectionId = const Value.absent(),
                Value<String?> collectionName = const Value.absent(),
                Value<String?> collectionPosterPath = const Value.absent(),
                Value<String?> collectionBackdropPath = const Value.absent(),
                Value<DateTime?> fetchedAt = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
              }) => MoviesCompanion.insert(
                tmdbId: tmdbId,
                title: title,
                overview: overview,
                releaseDate: releaseDate,
                posterPath: posterPath,
                rated: rated,
                runtime: runtime,
                status: status,
                originalLanguage: originalLanguage,
                imdbId: imdbId,
                genres: genres,
                collectionId: collectionId,
                collectionName: collectionName,
                collectionPosterPath: collectionPosterPath,
                collectionBackdropPath: collectionBackdropPath,
                fetchedAt: fetchedAt,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MoviesTable, MovieRow>(table),
                  BaseReferences<_$AppDatabase, $MoviesTable, MovieRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MoviesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MoviesTable,
      MovieRow,
      $$MoviesTableFilterComposer,
      $$MoviesTableOrderingComposer,
      $$MoviesTableAnnotationComposer,
      $$MoviesTableCreateCompanionBuilder,
      $$MoviesTableUpdateCompanionBuilder,
      (MovieRow, BaseReferences<_$AppDatabase, $MoviesTable, MovieRow>),
      MovieRow,
      PrefetchHooks Function()
    >;
typedef $$FavoritesTableCreateCompanionBuilder = FavoritesCompanion Function({
  Value<int> tmdbId,
});
typedef $$FavoritesTableUpdateCompanionBuilder = FavoritesCompanion Function({
  Value<int> tmdbId,
});

class $$FavoritesTableFilterComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get tmdbId => $composableBuilder(
    column: $table.tmdbId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoritesTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get tmdbId => $composableBuilder(
    column: $table.tmdbId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoritesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get tmdbId =>
      $composableBuilder(column: $table.tmdbId, builder: (column) => column);
}

class $$FavoritesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoritesTable,
          Favorite,
          $$FavoritesTableFilterComposer,
          $$FavoritesTableOrderingComposer,
          $$FavoritesTableAnnotationComposer,
          $$FavoritesTableCreateCompanionBuilder,
          $$FavoritesTableUpdateCompanionBuilder,
          (Favorite, BaseReferences<_$AppDatabase, $FavoritesTable, Favorite>),
          Favorite,
          PrefetchHooks Function()
        > {
  $$FavoritesTableTableManager(_$AppDatabase db, $FavoritesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoritesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoritesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoritesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> tmdbId = const Value.absent(),
          }) => FavoritesCompanion(tmdbId: tmdbId),
          createCompanionCallback: ({
            Value<int> tmdbId = const Value.absent(),
          }) => FavoritesCompanion.insert(tmdbId: tmdbId),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FavoritesTable, Favorite>(table),
                  BaseReferences<_$AppDatabase, $FavoritesTable, Favorite>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoritesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoritesTable,
      Favorite,
      $$FavoritesTableFilterComposer,
      $$FavoritesTableOrderingComposer,
      $$FavoritesTableAnnotationComposer,
      $$FavoritesTableCreateCompanionBuilder,
      $$FavoritesTableUpdateCompanionBuilder,
      (Favorite, BaseReferences<_$AppDatabase, $FavoritesTable, Favorite>),
      Favorite,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MoviesTableTableManager get movies =>
      $$MoviesTableTableManager(_db, _db.movies);
  $$FavoritesTableTableManager get favorites =>
      $$FavoritesTableTableManager(_db, _db.favorites);
}
