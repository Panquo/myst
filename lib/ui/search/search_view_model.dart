import 'package:material_ui/material_ui.dart';
import 'package:myst/data/repositories/movie_repository.dart';
import 'package:myst/domain/models/movie.dart';

class SearchViewModel extends ChangeNotifier {
  SearchViewModel(this._repo);
  final MovieRepository _repo;

  List<Movie> results = [];
  bool isLoading = false;
  String? error;
  int _requestId = 0;

  void prepareSearch() {
    _requestId++;
    isLoading = true;
    error = null;
    notifyListeners();
  }

  Future<void> search(String text) async {
    final query = text.trim();
    if (query.isEmpty) {
      clear();
      return;
    }

    final requestId = ++_requestId;
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      final searchResults = await _repo.searchMovies(query);
      if (requestId == _requestId) {
        results = searchResults;
      }
    } catch (_) {
      if (requestId == _requestId) {
        error = 'Search failed';
      }
    } finally {
      if (requestId == _requestId) {
        isLoading = false;
        notifyListeners();
      }
    }
  }

  void clear() {
    _requestId++;
    results = [];
    isLoading = false;
    error = null;
    notifyListeners();
  }
}
