import 'package:flutter_pokemon_injectable/features/data/models/pokemon_data.dart';
import 'package:flutter_pokemon_injectable/features/data/models/pokemon_name_data.dart';

abstract class PokemonRemoteDataSource {
  Future<SpeciesPageModel> fetchSpeciesPage({
    required int offset,
    required int limit,
  });

  Future<PokemonData> fetchPokemonDetails({
    required String name,
  });
}
