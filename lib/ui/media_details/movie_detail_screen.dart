import 'package:material_ui/material_ui.dart';
import 'package:myst/domain/utils/tmdb_helper.dart';
import 'package:myst/ui/media_details/movie_detail_view_model.dart';
import 'package:provider/provider.dart';

class MovieDetailsScreen extends StatelessWidget {
  // Constructor with required TMDb ID.
  const MovieDetailsScreen({super.key});

  // Creates the state for this widget.
  // Tracks whether the movie is marked as favorite.
  final bool isFavorite = false;

  // Checks if the movie is already marked as a favorite.
  Widget _buildBody(MovieDetailsViewModel viewModel) {
    if (viewModel.isLoading && viewModel.details == null) {
      return Center(child: const CircularProgressIndicator());
    }
    // Old results stay visible while typing, which avoids flicker.
    final movieDetails = viewModel.details;
    if (movieDetails == null) {
      return viewModel.error != null
          ? Center(child: Text(viewModel.error!))
          : const Center(child: CircularProgressIndicator());
    }
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0), // Adds padding around the content.
        child: Column(
          children: [
            movieDetails.poster != null
                ? Image.network(TmdbHelper.getPosterUrl(movieDetails.poster!))
                : const SizedBox(), // Displays the movie poster.
            const SizedBox(height: 10), // Adds spacing.
            // Displays the movie title with bold styling.
            Text(
              movieDetails.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10), // Adds spacing.
            // Displays the IMDb rating of the movie.
            Text('Rating: ${movieDetails.voteAverage}'),
            const SizedBox(height: 10), // Adds spacing.
            // Displays the plot/description of the movie.
            Text(movieDetails.overview),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movie Details'), // App bar title.
        backgroundColor: Colors.green, // App bar background color.
        foregroundColor: Colors.white, // App bar text color.
        // actions: [
        //   // Favorite button to toggle the favorite status.
        //   IconButton(
        //     icon: Icon(
        //       isFavorite ? Icons.favorite : Icons.favorite_border,
        //     ), // Icon changes based on favorite status.
        //     onPressed:
        //         _toggleFavorite, // Toggles the favorite status when pressed.
        //   ),
        // ],
      ),
      // Displays a loading indicator if movie details are not loaded yet.
      body: Consumer<MovieDetailsViewModel>(
        builder: (context, viewModel, _) => _buildBody(viewModel),
      ),
    );
  }
}
