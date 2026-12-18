import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:myst/data/repositories/movie_repository.dart';
import 'package:myst/ui/media_details/movie_detail_screen.dart';
import 'package:myst/ui/media_details/movie_detail_view_model.dart';
import 'package:myst/data/services/local/database.dart';
import 'package:myst/ui/search/search_view_model.dart';
import 'package:myst/ui/search/widget/search_pill.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  Timer? _debounce;
  String _query = '';

  @override
  void initState() {
    super.initState();
    context.read<SearchViewModel>().clear();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    final query = value.trim();
    setState(() {
      _query = query;
    });
    final viewModel = context.read<SearchViewModel>();
    if (query.isEmpty) {
      viewModel.clear();
      return;
    }

    viewModel.prepareSearch();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted && query == _query) {
        unawaited(viewModel.search(query));
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  Widget _buildBody(SearchViewModel viewModel) {
    if (_query.isEmpty) return const SizedBox.shrink();
    // Old results stay visible while typing, which avoids flicker.
    if (viewModel.error != null) {
      return Center(child: Text(viewModel.error!));
    }
    if (viewModel.results.isEmpty) {
      return Center(
        child: viewModel.isLoading
            ? const CircularProgressIndicator()
            : const Text('No results'),
      );
    }
    return ListView.builder(
      key: const ValueKey('results'),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: viewModel.results.length,
      itemBuilder: (context, index) {
        final movie =
            viewModel.results[index]; // Fetches the movie at the current index.
        return Card(
          margin: const EdgeInsets.all(8.0), // Card margin.
          elevation: 5, // Card elevation effect.
          child: ListTile(
            leading: Image.network(
              'https://image.tmdb.org/t/p/w500${movie.poster ?? ''}',
            ), // Displays the movie poster.
            title: Text(movie.title), // Displays the movie title.
            subtitle: Text(movie.year), // Displays the movie year.
            trailing: const Icon(
              Icons.arrow_forward,
            ), // Arrow icon for navigation.
            onTap: () {
              // Navigates to MovieDetailsScreen with the selected movie's IMDb ID.
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChangeNotifierProvider(
                    create: (_) => MovieDetailsViewModel(
                      context.read<MovieRepository>(),
                      movie.tmdbID,
                      context.read<AppDatabase>().moviesDao,
                    )..load(),
                    child: const MovieDetailsScreen(),
                  ),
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
                      flightShuttleBuilder: (_, _, _, _, _) =>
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
                child: Consumer<SearchViewModel>(
                  builder: (context, viewModel, _) => _buildBody(viewModel),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
