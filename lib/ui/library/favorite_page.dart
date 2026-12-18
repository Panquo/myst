import 'package:material_ui/material_ui.dart';
import 'package:myst/data/repositories/movie_repository.dart';
import 'package:myst/domain/utils/db_helper.dart';
import 'package:myst/domain/models/movie.dart';
import 'package:myst/data/services/tmdb/tmdb_api_service.dart';
import 'package:myst/ui/media_details/movie_detail_screen.dart';
import 'package:myst/ui/media_details/movie_detail_view_model.dart';
import 'package:provider/provider.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  // DBHelper instance to manage favorites.
  final DBHelper _dbHelper = DBHelper();

  final TmdbApiService _movieService = TmdbApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Movies'), // App bar title.
        backgroundColor: Colors.green, // App bar background color.
        foregroundColor: Colors.white, // App bar text color.
      ),

      // Builds the body of the screen using FutureBuilder
      // to load favorite movies asynchronously.
      body: FutureBuilder<List<Movie>>(
        future: _dbHelper
            .getFavorites(), // Fetches favorite movies from the database.
        builder: (context, snapshot) {
          // If data is not yet available, show a loading spinner.
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          // If there are no favorite movies, display a message.
          if (snapshot.data!.isEmpty) {
            return const Center(child: Text('No favorite movies'));
          }

          // Displays the list of favorite movies.
          return ListView.builder(
            itemCount: snapshot.data!.length, // Number of favorite movies.
            itemBuilder: (context, index) {
              final movie = snapshot
                  .data![index]; // Fetches the movie at the current index.

              // Displays each movie as a ListTile with an image, title, and year.
              return ListTile(
                leading: Image.network(
                  _movieService.getPosterUrl(movie.poster ?? ''),
                ), // Displays the movie poster.
                title: Text(movie.title), // Displays the movie title.
                subtitle: Text(movie.year), // Displays the movie release year.
                // Navigates to the MovieDetailsScreen when tapped.
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChangeNotifierProvider(
                        create: (_) => MovieDetailsViewModel(
                          context.read<MovieRepository>(),
                          movie.tmdbID,
                        )..load(),
                        child: const MovieDetailsScreen(),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
