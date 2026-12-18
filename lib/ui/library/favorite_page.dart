import 'package:material_ui/material_ui.dart';
import 'package:myst/data/repositories/movie_repository.dart';
import 'package:myst/data/services/local/database.dart';
import 'package:myst/domain/models/movie_detail.dart';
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
      body: FutureBuilder<List<int>>(
        future: context.read<AppDatabase>().moviesDao.getFavoriteTmdbIds(),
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
              final tmdbID = snapshot.data![index];
              return FutureBuilder<MovieDetails>(
                future: context.read<MovieRepository>().getMovieById(tmdbID),
                builder: (context, movieSnapshot) {
                  if (movieSnapshot.hasError) {
                    return ListTile(
                      title: Text('Unable to load movie $tmdbID'),
                      subtitle: Text(movieSnapshot.error.toString()),
                    );
                  }
                  if (!movieSnapshot.hasData) {
                    return const ListTile(
                      leading: CircularProgressIndicator(),
                      title: Text('Loading movie...'),
                    );
                  }

                  final movie = movieSnapshot.data!;
                  return ListTile(
                    leading: movie.poster == null
                        ? const SizedBox(width: 50)
                        : Image.network(
                            _movieService.getPosterUrl(movie.poster!),
                          ),
                    title: Text(movie.title),
                    subtitle: Text(movie.year),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChangeNotifierProvider(
                            create: (_) => MovieDetailsViewModel(
                              context.read<MovieRepository>(),
                              tmdbID,
                              context.read<AppDatabase>().moviesDao,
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
          );
        },
      ),
    );
  }
}
