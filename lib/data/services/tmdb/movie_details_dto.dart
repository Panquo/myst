import 'package:myst/data/services/tmdb/movie_dto.dart';
import 'package:myst/domain/models/movie_detail.dart';

class MovieDetailsDTO extends MovieDTO {
  final CollectionDTO? belongsToCollection;
  final int budget;
  final List<GenreDTO> genres;
  final String homepage;
  final String imdbId;
  final List<String> originCountries;
  final List<ProductionCompanyDTO> productionCompanies;
  final List<ProductionCountryDTO> productionCountries;
  final int revenue;
  final int runtime;
  final List<SpokenLanguageDTO> spokenLanguages;
  final String status;
  final String tagline;

  MovieDetailsDTO({
    required super.tmdbID,
    required super.title,
    required super.releaseDate,
    required super.posterPath,
    required super.backdropPath,
    required super.adult,
    required super.overview,
    required super.genreIds,
    required super.originalTitle,
    required super.originalLanguage,
    required super.popularity,
    required super.video,
    required super.voteAverage,
    required super.voteCount,
    this.belongsToCollection,
    required this.budget,
    required this.genres,
    required this.homepage,
    required this.imdbId,
    required this.originCountries,
    required this.productionCompanies,
    required this.productionCountries,
    required this.revenue,
    required this.runtime,
    required this.spokenLanguages,
    required this.status,
    required this.tagline,
  });
  factory MovieDetailsDTO.fromJson(Map<String, dynamic> json) {
    return MovieDetailsDTO(
      tmdbID: json['id'],
      title: json['title'],
      releaseDate: json['release_date'],
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
      adult: json['adult'],
      overview: json['overview'],
      genreIds: List<int>.from(
        json['genre_ids'] ??
            (json['genres'] as List<dynamic>? ?? []).map(
              (genre) => genre['id'],
            ),
      ),
      originalTitle: json['original_title'],
      originalLanguage: json['original_language'],
      popularity: json['popularity'],
      video: json['video'],
      voteAverage: json['vote_average'].toDouble(),
      voteCount: json['vote_count'],
      belongsToCollection: json['belongs_to_collection'] != null
          ? CollectionDTO.fromJson(json['belongs_to_collection'])
          : null,
      budget: json['budget'] ?? 0,
      genres: List<GenreDTO>.from(
        json['genres'].map((x) => GenreDTO.fromJson(x)),
      ),
      homepage: json['homepage'] ?? '',
      imdbId: json['imdb_id'] ?? '',
      originCountries: List<String>.from(json['origin_countries'] ?? []),
      productionCompanies: List<ProductionCompanyDTO>.from(
        (json['production_companies'] as List<dynamic>? ?? []).map(
          (x) => ProductionCompanyDTO.fromJson(x),
        ),
      ),
      productionCountries: List<ProductionCountryDTO>.from(
        (json['production_countries'] as List<dynamic>? ?? []).map(
          (x) => ProductionCountryDTO.fromJson(x),
        ),
      ),
      revenue: json['revenue'] ?? 0,
      runtime: json['runtime'] ?? 0,
      spokenLanguages: List<SpokenLanguageDTO>.from(
        (json['spoken_languages'] as List<dynamic>? ?? []).map(
          (x) => SpokenLanguageDTO.fromJson(x),
        ),
      ),
      status: json['status'] ?? '',
      tagline: json['tagline'] ?? '',
    );
  }

  MovieDetails toDetails() {
    return MovieDetails(
      title: title,
      releaseDate: releaseDate,
      rated: voteAverage.toString(),
      genres: genres.map((genre) => genre.name).toList(),
      overview: overview,
      belongsToCollection: belongsToCollection == null
          ? null
          : Collection(
              id: belongsToCollection!.id,
              name: belongsToCollection!.name,
              posterPath: belongsToCollection!.posterPath,
              backdropPath: belongsToCollection!.backdropPath,
            ),
      imdbId: imdbId,
      runtime: runtime,
      status: status,
      originalLanguage: originalLanguage,
      tmdbID: tmdbID,
      year: releaseDate,
      poster: posterPath,
    );
  }
}

class CollectionDTO {
  final int id;
  final String name;
  final String? posterPath;
  final String? backdropPath;

  CollectionDTO({
    required this.id,
    required this.name,
    this.posterPath,
    this.backdropPath,
  });

  factory CollectionDTO.fromJson(Map<String, dynamic> json) {
    return CollectionDTO(
      id: json['id'],
      name: json['name'],
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
    );
  }
}

class GenreDTO {
  final int id;
  final String name;

  GenreDTO({required this.id, required this.name});

  factory GenreDTO.fromJson(Map<String, dynamic> json) {
    return GenreDTO(id: json['id'], name: json['name']);
  }
}

class ProductionCompanyDTO {
  final int id;
  final String name;
  final String? logoPath;
  final String originCountry;

  ProductionCompanyDTO({
    required this.id,
    required this.name,
    this.logoPath,
    required this.originCountry,
  });

  factory ProductionCompanyDTO.fromJson(Map<String, dynamic> json) {
    return ProductionCompanyDTO(
      id: json['id'],
      name: json['name'],
      logoPath: json['logo_path'],
      originCountry: json['origin_country'],
    );
  }
}

class ProductionCountryDTO {
  final String iso31661;
  final String name;

  ProductionCountryDTO({required this.iso31661, required this.name});

  factory ProductionCountryDTO.fromJson(Map<String, dynamic> json) {
    return ProductionCountryDTO(
      iso31661: json['iso_3166_1'],
      name: json['name'],
    );
  }
}

class SpokenLanguageDTO {
  final String iso6391;
  final String name;

  SpokenLanguageDTO({required this.iso6391, required this.name});

  factory SpokenLanguageDTO.fromJson(Map<String, dynamic> json) {
    return SpokenLanguageDTO(iso6391: json['iso_639_1'], name: json['name']);
  }
}
