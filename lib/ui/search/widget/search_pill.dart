
import 'package:material_ui/material_ui.dart';

const searchHeroTag = 'search-bar';

class SearchPill extends StatelessWidget {
  const SearchPill({super.key, required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 56,
          child: Row(
            children: [
              const SizedBox(width: 16),
              const Icon(Icons.search),
              const SizedBox(width: 12),
              Expanded(child: child),
              const SizedBox(width: 16),
            ],
          ),
        ),
      ),
    );
  }
}