import 'package:material_ui/material_ui.dart';
import 'package:myst/ui/library/favorite_page.dart';
import 'package:myst/ui/search/search_page.dart';
import 'package:myst/ui/search/widget/search_pill.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});


  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  void _openSearch(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 350),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, _, _) => const SearchPage(),
        transitionsBuilder: (_, animation, _, child) => FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: child,
        ),
      ),
    );
  }
  void _openFavorites(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 350),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, _, _) => const FavoritesPage(),
        transitionsBuilder: (_, animation, _, child) => FadeTransition(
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
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Hero(
                            tag: searchHeroTag,
                            child: SearchPill(
                              onTap: () => _openSearch(context),
                              child: const Text('Search'),
                            ),
                          ),
                        ),
                  TextButton(
                    onPressed: () => _openFavorites(context),
                    child: Text('Favorites'),
                  ),
                      ],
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
