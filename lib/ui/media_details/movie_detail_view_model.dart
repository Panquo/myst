import 'package:material_ui/material_ui.dart';
import 'package:myst/data/repositories/movie_repository.dart';
import 'package:myst/domain/models/movie_detail.dart';

class MovieDetailsViewModel extends ChangeNotifier {
  MovieDetailsViewModel(this._repo, this._tmdbID);
  final MovieRepository _repo;
  final int _tmdbID;

  MovieDetails? details;
  bool isLoading = false;
  String? error;


  Future<void> load() async {
    _repo.getMovieById( _tmdbID).then((movie) {
      details = movie;
      isLoading = false;
      notifyListeners();
    }).catchError((e) {
      error = e.toString();
      isLoading = false;
      notifyListeners();
    });
  }


}
