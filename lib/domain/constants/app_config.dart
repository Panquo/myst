class AppConfig {
  static const String omdbApiKey = String.fromEnvironment('OMDB_API_KEY');
  static const String tmdbApiKey = String.fromEnvironment('TMDB_API_KEY');
  static const String baseUrl = String.fromEnvironment('BASE_URL');
}