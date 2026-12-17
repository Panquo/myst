import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:myst/domain/models/movie.dart';
import 'package:myst/data/services/movie_service.dart';
import 'package:myst/ui/core/detail/movie_detail_screen.dart';
import 'package:myst/ui/search/widget/search_pill.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  Timer? _debounce;
  String _query = '';
  List<Movie> _results = [];
  bool _loading = false;

  final _movieService = MovieApiService();

  void _onChanged(String value) {
    _debounce?.cancel();
    final query = value.trim();
    setState(() {
      _query = query;
      _loading = query.isNotEmpty;
      if (query.isEmpty) _results = [];
    });
    if (query.isEmpty) return;

    _debounce = Timer(const Duration(milliseconds: 300), () async {
      final results = await _search(query);
      // Ignore answers to an old query.
      if (!mounted || query != _query) return;
      setState(() {
        _results = results;
        _loading = false;
      });
    });
  }

  // Replace with your real data source.
  Future<List<Movie>> _search(String q) async {
      return _movieService.fetchMovies(q);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  Widget _buildBody() {
    if (_query.isEmpty) return const SizedBox.shrink();
    // Old results stay visible while typing, which avoids flicker.
    if (_results.isEmpty) {
      return Center(
        child: _loading
            ? const CircularProgressIndicator()
            : const Text('No results'),
      );
    }
    return ListView.builder(
      key: const ValueKey('results'),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: _results.length,
      itemBuilder: (context, index) {
                        final movie = _results[index]; // Fetches the movie at the current index.
                        return Card(
                          margin: const EdgeInsets.all(8.0), // Card margin.
                          elevation: 5, // Card elevation effect.
                          child: ListTile(
                            leading: Image.network(
                              _movieService.getPosterUrl(movie.poster ?? ''),
                            ), // Displays the movie poster.
                            title: Text(
                              movie.title,
                            ), // Displays the movie title.
                            subtitle: Text(
                              movie.year,
                            ), // Displays the movie year.
                            trailing: const Icon(
                              Icons.arrow_forward,
                            ), // Arrow icon for navigation.
                            onTap: () {
                              // Navigates to MovieDetailsScreen with the selected movie's IMDb ID.
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      MovieDetailsScreen(tmdbID: movie.tmdbID), // Passes the TMDb ID to the details screen.
                                ),
                              );
                            },
                          ),
                        );
                      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 8, 16, 8),
              child: Row(
                children: [
                  const BackButton(),
                  Expanded(
                    child: Hero(
                      tag: searchHeroTag,
                      // Fly a plain copy, not the live TextField.
                      flightShuttleBuilder: (_, __, ___, ____, _____) =>
                          const SearchPill(child: Text('Search')),
                      child: SearchPill(
                        child: TextField(
                          autofocus: true,
                          textInputAction: TextInputAction.search,
                          onChanged: _onChanged,
                          decoration: const InputDecoration.collapsed(
                            hintText: 'Search',
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: _buildBody(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}