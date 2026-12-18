import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:myst/data/services/tmdb/movie_dto.dart';
import 'package:myst/data/services/tmdb/movie_details_dto.dart';
import 'package:myst/domain/constants/app_config.dart';
import 'package:myst/domain/models/movie_detail.dart';

class TmdbApiService {
  // Replace with your OMDb API key.
  final String omdbApiKey = AppConfig.omdbApiKey;
  final String tmdbApiKey = AppConfig.tmdbApiKey;

  // Fetches a list of movies based on the search query.
  Future<List<MovieDTO>> searchMovies(String searchQuery) async {
    final response = await http.get(
      Uri.https('api.themoviedb.org', '/3/search/movie', {
        'query': searchQuery,
        'api_key': tmdbApiKey,
      }),
    );

    if (response.statusCode == 200) {
      // Decodes the JSON response and extracts
      // the 'Search' list.
      List<dynamic> moviesJson = jsonDecode(response.body)['results'];

      // Logs the list of movies.
      log(moviesJson.toString());

      // Maps each JSON object to a Movie
      // instance and returns the list.
      return moviesJson.map((json) => MovieDTO.fromJson(json)).toList();
    } else {
      // Throws an exception if the request fails.
      throw Exception('Failed to load movies');
    }
  }

  // Fetches detailed information for a specific
  // movie by its TMDb ID.
  Future<MovieDetails> fetchMovieDetails(int tmdbID) async {
    final response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/movie/$tmdbID?api_key=$tmdbApiKey',
      ),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return MovieDetailsDTO.fromJson(json).toDetails();
    } else {
      // Throws an exception if the request fails.
      throw Exception('Failed to load movie details');
    }
  }

  String getPosterUrl(String posterPath) {
    // Constructs the full URL for the movie poster.
    return 'https://image.tmdb.org/t/p/w500$posterPath';
  }
}
