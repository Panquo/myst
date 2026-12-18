import 'package:myst/data/services/local/movies_dao.dart';
import 'package:myst/data/services/local/movie_row_mapper.dart';
import 'package:myst/data/services/tmdb/tmdb_api_service.dart';
import 'package:myst/domain/models/movie.dart';
import 'package:myst/domain/models/movie_detail.dart';

abstract class MovieRepository {
  Future<List<Movie>> searchMovies(String searchQuery);
  Future<MovieDetails> getMovieById(int id);
}

class MovieRepositoryImpl implements MovieRepository {
  final TmdbApiService apiService;
  final MoviesDao moviesDao;

  MovieRepositoryImpl(this.apiService, this.moviesDao);

  @override
  Future<List<Movie>> searchMovies(String searchQuery) async {
    final dtos = await apiService.searchMovies(searchQuery);
    return dtos.map((d) => d.toDomain()).toList();
  }

  @override
  Future<MovieDetails> getMovieById(int id) async {
    final movie = await moviesDao.findByTmdbId(id);
    if (movie != null) {
      return movie.toDetails();
    }
    final details = await apiService.fetchMovieDetails(id);
    await moviesDao.upsert(details.toCompanion());
    return details;
  }
}
