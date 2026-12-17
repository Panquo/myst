import 'package:material_ui/material_ui.dart';
import 'package:myst/domain/models/movie.dart';
import 'package:myst/data/services/movie_service.dart';
import 'package:myst/ui/core/movie_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});


  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<Movie> _searchResults = [];
  final MovieApiService _movieService = MovieApiService();

  void _searchMovies() async {
    final query = _searchController.text;
    if (query.isNotEmpty) {
      final results = await _movieService.fetchMovies(query);
      setState(() {
        _searchResults.clear();
        _searchResults.addAll(results);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Movie Search')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(labelText: 'Search Movies'),
            ),
            ElevatedButton(
              onPressed: _searchMovies,
              child: const Text('Search'),
            ),
            Expanded(
              child: _searchResults.isEmpty
                  ? const Center(
                      child: Text('No movies found'),
                    ) // No results message.
                  : ListView.builder(
                      itemCount: _searchResults.length, // Number of movies to display.
                      itemBuilder: (context, index) {
                        final movie = _searchResults[index]; // Fetches the movie at the current index.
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
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
