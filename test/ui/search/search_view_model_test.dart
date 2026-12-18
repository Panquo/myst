import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:myst/data/repositories/movie_repository.dart';
import 'package:myst/domain/models/movie.dart';
import 'package:myst/domain/models/movie_detail.dart';
import 'package:myst/ui/search/search_view_model.dart';

void main() {
  test('a stale response cannot replace newer search results', () async {
    final repository = _QueuedMovieRepository();
    final viewModel = SearchViewModel(repository);
    addTearDown(viewModel.dispose);

    final oldSearch = viewModel.search('old');
    final newSearch = viewModel.search('new');
    repository.responses[1].complete([_movie(2, 'New')]);
    await newSearch;
    repository.responses[0].complete([_movie(1, 'Old')]);
    await oldSearch;

    expect(viewModel.results.single.title, 'New');
    expect(viewModel.isLoading, isFalse);
  });
}

Movie _movie(int id, String title) => Movie(
  tmdbID: id,
  title: title,
  year: '2024',
);

class _QueuedMovieRepository implements MovieRepository {
  final List<Completer<List<Movie>>> responses = [];

  @override
  Future<List<Movie>> searchMovies(String searchQuery) {
    final response = Completer<List<Movie>>();
    responses.add(response);
    return response.future;
  }

  @override
  Future<MovieDetails> getMovieById(int id) {
    throw UnimplementedError();
  }
}
