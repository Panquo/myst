import 'package:material_ui/material_ui.dart';
import 'package:myst/data/repositories/movie_repository.dart';
import 'package:myst/data/services/local/database.dart';
import 'package:myst/data/services/tmdb/tmdb_api_service.dart';
import 'package:myst/ui/core/home_page.dart';
import 'package:myst/ui/search/search_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AppDatabase>(
          create: (_) => AppDatabase(),
          dispose: (_, db) => db.close(),
        ),
        Provider<MovieRepository>(
          create: (context) => MovieRepositoryImpl(
            TmdbApiService(),
            context.read<AppDatabase>().moviesDao,
          ),
        ),
        ChangeNotifierProvider(
          create: (context) => SearchViewModel(context.read<MovieRepository>()),
        ),
      ],
      child: MaterialApp(title: 'Myst', home: HomePage()),
    );
  }
}
