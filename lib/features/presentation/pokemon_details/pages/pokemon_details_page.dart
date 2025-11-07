// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_pokemon_injectable/features/presentation/pokemon_details/bloc/pokemon_details_bloc.dart';

// class PokemonDetailsPage extends StatefulWidget {
//   const PokemonDetailsPage({super.key, required this.name});
//   final String name;

//   @override
//   State<PokemonDetailsPage> createState() => _PokemonDetailsPageState();
// }

// class _PokemonDetailsPageState extends State<PokemonDetailsPage> {
//   @override
//   void initState() {
//     super.initState();
//     context.read<PokemonDetailsBloc>().add(PokemonDetailsEvent.load(widget.name));
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Scaffold(
//       appBar: AppBar(title: Text(widget.name)),
//       body: BlocBuilder<PokemonDetailsBloc, PokemonDetailsState>(
//         builder: (context, state) {
//           return state.when(
//             initial: () => const Center(child: CircularProgressIndicator()),
//             loading: () => const Center(child: CircularProgressIndicator()),
//             error: (f) => Center(child: Text('Error: ${f.runtimeType}')),
//             success: (p) => SingleChildScrollView(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Center(child: Image.network(p.imageUrl, width: 220, height: 220)),
//                   const SizedBox(height: 12),
//                   Text(p.name.toUpperCase(), style: theme.textTheme.headlineSmall),
//                   const SizedBox(height: 8),
//                   Wrap(spacing: 8, children: p.types.map((t) => Chip(label: Text(t))).toList()),
//                   const SizedBox(height: 8),
//                   Text('Height: ${p.height}'),
//                   Text('Weight: ${p.weight}'),
//                   Text('XP: ${p.baseExperience ?? '-'}'),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_pokemon_injectable/features/presentation/pokemon_details/bloc/pokemon_details_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class PokemonDetailsPage extends StatefulWidget {
  const PokemonDetailsPage({super.key, required this.name});
  final String name;

  @override
  State<PokemonDetailsPage> createState() => _PokemonDetailsPageState();
}

class _PokemonDetailsPageState extends State<PokemonDetailsPage> {
  @override
  void initState() {
    super.initState();
    context.read<PokemonDetailsBloc>().add(PokemonDetailsEvent.load(widget.name));
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: cs.surface,
      body: Stack(
        children: [
          const _FancyBackground(),
          SafeArea(
            child: BlocBuilder<PokemonDetailsBloc, PokemonDetailsState>(
              builder: (context, state) {
                return state.when(
                  initial: () => const _Loading(),
                  loading: () => const _Loading(),
                  error: (f) => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.error_outline_rounded, size: 56, color: cs.error),
                          const SizedBox(height: 12),
                          Text(
                            'Couldn’t load Pokémon',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          Opacity(
                            opacity: 0.75,
                            child: Text(
                              f.when(
                                network: (m) => m ?? 'Network error',
                                server: (m) => m ?? 'Server error',
                                unknown: (m) => m ?? 'Unknown error',
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(height: 16),
                          FilledButton(
                            onPressed: () =>
                                context.read<PokemonDetailsBloc>().add(PokemonDetailsEvent.load(widget.name)),
                            child: const Text('Try again'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  success: (p) {
                    final name = p.name;
                    final upper = name.toUpperCase();

                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.arrow_back_rounded),
                                onPressed: () => Navigator.of(context).pop(),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  name,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 48),
                            ],
                          ),
                        ),
                        const SizedBox(height: 6),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: _GlassCard(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  Hero(
                                    tag: 'avatar-$name',
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      child: Image.network(
                                        p.imageUrl,
                                        height: 200,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ).animate().fadeIn(duration: 250.ms),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: _GlassCard(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    upper,
                                    style: GoogleFonts.inter(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Wrap(
                                    spacing: 10,
                                    runSpacing: 10,
                                    children: p.types.map((t) => _TypeChip(type: t)).toList(),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            children: [
                              Expanded(
                                child: _StatTile(
                                  label: 'Height',
                                  value: '${p.height}',
                                  icon: Icons.height_rounded,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _StatTile(
                                  label: 'Weight',
                                  value: '${p.weight}',
                                  icon: Icons.fitness_center_rounded,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _StatTile(
                                  label: 'XP',
                                  value: p.baseExperience?.toString() ?? '–',
                                  icon: Icons.stars_rounded,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Center(
      child: CircularProgressIndicator(
        color: cs.primary,
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          colors: [
            cs.surfaceContainerHighest.withOpacity(0.85),
            cs.surface.withOpacity(0.85),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: cs.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: cs.shadow.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return _GlassCard(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: cs.primaryContainer.withOpacity(0.8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: cs.onPrimaryContainer),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Opacity(
                    opacity: 0.75,
                    child: Text(label, style: const TextStyle(fontSize: 12)),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TypeChip extends StatelessWidget {
  const _TypeChip({required this.type});
  final String type;

  @override
  Widget build(BuildContext context) {
    final c = _typeColor(type, Theme.of(context).brightness == Brightness.dark);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: c.withOpacity(0.20),
        border: Border.all(color: c.withOpacity(0.45)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        type,
        style: TextStyle(
          color: c.withOpacity(0.95),
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

class _FancyBackground extends StatelessWidget {
  const _FancyBackground();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                cs.primary.withOpacity(0.18),
                cs.secondary.withOpacity(0.10),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        Align(
          alignment: const Alignment(1.1, -0.9),
          child: Icon(
            Icons.catching_pokemon_rounded,
            size: 200,
            color: cs.primary.withOpacity(0.08),
          ),
        ),
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: const SizedBox.expand(),
        ),
      ],
    );
  }
}

Color _typeColor(String type, bool dark) {
  switch (type.toLowerCase()) {
    case 'grass':
      return const Color(0xFF22C55E);
    case 'poison':
      return const Color(0xFFA855F7);
    case 'fire':
      return const Color(0xFFEF4444);
    case 'water':
      return const Color(0xFF3B82F6);
    case 'bug':
      return const Color(0xFF84CC16);
    case 'flying':
      return const Color(0xFF60A5FA);
    case 'electric':
      return const Color(0xFFF59E0B);
    case 'ground':
      return const Color(0xFFD97706);
    case 'rock':
      return const Color(0xFFA3A3A3);
    case 'psychic':
      return const Color(0xFFEC4899);
    case 'ice':
      return const Color(0xFF67E8F9);
    case 'dragon':
      return const Color(0xFF0EA5E9);
    case 'dark':
      return const Color(0xFF334155);
    case 'steel':
      return const Color(0xFF94A3B8);
    case 'fairy':
      return const Color(0xFFF472B6);
    case 'ghost':
      return const Color(0xFF8B5CF6);
    case 'fighting':
      return const Color(0xFFDC2626);
    case 'normal':
    default:
      return dark ? const Color(0xFFCBD5E1) : const Color(0xFF64748B);
  }
}
