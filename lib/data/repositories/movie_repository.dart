import 'package:myst/domain/models/movie.dart';
import 'package:myst/domain/models/movie_detail.dart';
import 'package:myst/data/services/movie_service.dart';

abstract class MovieRepository {
  Future<List<Movie>> getMovies(String searchQuery);
  Future<MovieDetails> getMovieById(int id);
}

class MovieRepositoryImpl implements MovieRepository {
  final MovieApiService apiService;

  MovieRepositoryImpl(this.apiService);

  @override
  Future<List<Movie>> getMovies(String searchQuery) async {
    return  apiService.fetchMovies(searchQuery);
  }

  @override
  Future<MovieDetails> getMovieById(int id) async {
    return apiService.fetchMovieDetails(id);
  }

}
