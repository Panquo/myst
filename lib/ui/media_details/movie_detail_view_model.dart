import 'package:material_ui/material_ui.dart';
import 'package:myst/data/repositories/movie_repository.dart';
import 'package:myst/data/services/local/movies_dao.dart';
import 'package:myst/domain/models/movie_detail.dart';

class MovieDetailsViewModel extends ChangeNotifier {
  MovieDetailsViewModel(this._repo, this._tmdbID, this._moviesDao);

  final MovieRepository _repo;
  final int _tmdbID;
  final MoviesDao _moviesDao;

  MovieDetails? details;
  bool isLoading = false;
  bool isFavorite = false;
  bool isUpdatingFavorite = false;
  String? error;

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    try {
      details = await _repo.getMovieById(_tmdbID);
    } catch (e) {
      error = e.toString();
    }

    try {
      isFavorite = await _moviesDao.isFavorite(_tmdbID);
    } catch (e) {
      error ??= 'Unable to load favorite status: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite() async {
    if (isUpdatingFavorite || details == null) return;
    isUpdatingFavorite = true;
    error = null;
    notifyListeners();
    try {
      if (isFavorite) {
        await _moviesDao.removeFavorite(_tmdbID);
      } else {
        await _moviesDao.addFavorite(_tmdbID);
      }
      isFavorite = !isFavorite;
    } catch (e) {
      error = 'Unable to update favorite: $e';
    } finally {
      isUpdatingFavorite = false;
      notifyListeners();
    }
  }
}
