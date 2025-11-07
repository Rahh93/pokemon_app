import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_pokemon_injectable/features/presentation/pokemons/bloc/pokemons_page_bloc.dart';
import 'package:flutter_pokemon_injectable/features/presentation/pokemons/widgets/pokemon_title.dart';

import 'package:go_router/go_router.dart';

class PokemonsPage extends StatefulWidget {
  const PokemonsPage({super.key});

  @override
  State<PokemonsPage> createState() => _PokemonsPageState();
}

class _PokemonsPageState extends State<PokemonsPage> {
  final controller = TextEditingController();
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    scrollController.addListener(_onScroll);
    context.read<PokemonsPageBloc>().add(const PokemonsPageEvent.queryChanged(''));
  }

  void _onScroll() {
    final bloc = context.read<PokemonsPageBloc>();
    final state = bloc.state;

    if (!scrollController.hasClients) return;

    const threshold = 160.0;
    final nearBottom = scrollController.position.pixels > scrollController.position.maxScrollExtent - threshold;

    if (!nearBottom) return;

    state.maybeWhen(
      success: (query, items, total, page, isPaginating, hasMore) {
        if (!isPaginating && hasMore) {
          bloc.add(const PokemonsPageEvent.nextPage());
        }
      },
      orElse: () {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokedex')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: 'Search Pokemon...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => context.read<PokemonsPageBloc>().add(PokemonsPageEvent.queryChanged(v)),
            ),
          ),
          Expanded(
            child: BlocBuilder<PokemonsPageBloc, PokemonsPageState>(
              builder: (context, state) {
                return state.when(
                  initial: () => const Center(child: CircularProgressIndicator()),
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (f) => Center(child: Text('Error: ${f.runtimeType}')),
                  success: (query, items, total, page, isPaginating, hasMore) {
                    if (items.isEmpty) return const Center(child: Text('No results.'));
                    return RefreshIndicator(
                      onRefresh: () async => context.read<PokemonsPageBloc>().add(const PokemonsPageEvent.refresh()),
                      child: ListView.separated(
                        controller: scrollController,
                        itemCount: items.length + (isPaginating ? 1 : 0),
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          if (index >= items.length) {
                            return const Padding(
                              padding: EdgeInsets.all(16),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }
                          final item = items[index];
                          return Padding(
                            padding: const EdgeInsets.only(left: 12, right: 12),
                            child: PokemonListItem(
                              index: index,
                              name: item.name,
                              onTap: () => context.push('/pokemon/${item.name}'),
                            ),
                          );
                        },
                      ),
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
