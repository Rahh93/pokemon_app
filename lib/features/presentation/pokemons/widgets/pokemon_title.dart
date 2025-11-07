import 'package:flutter/material.dart';

class PokemonListItem extends StatelessWidget {
  const PokemonListItem({
    super.key,
    required this.index,
    required this.name,
    required this.onTap,
  });

  final int index;
  final String name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Ink(
        height: 72,
        child: Row(
          children: [
            const SizedBox(width: 12),
            Hero(
              tag: 'avatar-$name',
              child: CircleAvatar(
                radius: 22,
                backgroundColor: cs.primaryContainer.withOpacity(0.7),
                child: Text(
                  initial,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(color: cs.onPrimaryContainer, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant.withOpacity(0.9)),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
