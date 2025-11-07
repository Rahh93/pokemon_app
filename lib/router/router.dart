import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_pokemon_injectable/core/di/injection.dart';
import 'package:flutter_pokemon_injectable/features/domain/usecases/get_pokemon_details.dart';
import 'package:flutter_pokemon_injectable/features/domain/usecases/search_pokemon_names.dart';
import 'package:flutter_pokemon_injectable/features/presentation/pokemon_details/bloc/pokemon_details_bloc.dart';
import 'package:flutter_pokemon_injectable/features/presentation/pokemon_details/pages/pokemon_details_page.dart';
import 'package:flutter_pokemon_injectable/features/presentation/pokemons/bloc/pokemons_page_bloc.dart';
import 'package:flutter_pokemon_injectable/features/presentation/pokemons/pages/pokemons_page.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (_, __) => BlocProvider(
        create: (_) => PokemonsPageBloc(getIt<SearchPokemonNames>()),
        child: const PokemonsPage(),
      ),
      routes: [
        GoRoute(
          path: 'pokemon/:name',
          builder: (_, state) {
            final name = state.pathParameters['name']!;
            return BlocProvider(
              create: (_) => PokemonDetailsBloc(getIt<GetPokemonDetails>()),
              child: PokemonDetailsPage(name: name),
            );
          },
        ),
      ],
    )
  ],
);
