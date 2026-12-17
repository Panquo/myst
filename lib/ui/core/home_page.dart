import 'package:material_ui/material_ui.dart';
import 'package:myst/domain/models/movie.dart';
import 'package:myst/data/services/movie_service.dart';
import 'package:myst/ui/core/detail/movie_detail_screen.dart';
import 'package:myst/ui/search/search_page.dart';
import 'package:myst/ui/search/widget/search_pill.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});


  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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

  void _openSearch(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 350),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, __, ___) => const SearchPage(),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Keeps the centered bar from jumping while the keyboard closes.
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: SizedBox(
                  // Below 1.0 so the first card peeks and invites scrolling.
                  height: constraints.maxHeight * 0.85,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Hero(
                        tag: searchHeroTag,
                        child: SearchPill(
                          onTap: () => _openSearch(context),
                          child: const Text('Search'),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SliverList.builder(
                itemCount: 10,
                itemBuilder: (_, i) => Card(
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: SizedBox(
                    height: 120,
                    child: Center(child: Text('Suggestion $i')),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
