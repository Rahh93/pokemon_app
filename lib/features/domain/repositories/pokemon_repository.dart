import 'package:dartz/dartz.dart';
import 'package:flutter_pokemon_injectable/core/error/failures.dart';
import 'package:flutter_pokemon_injectable/core/utils/paged_result.dart';
import 'package:flutter_pokemon_injectable/features/domain/model/pokemon.dart';
import 'package:flutter_pokemon_injectable/features/domain/model/pokemon_name.dart';

abstract class PokemonRepository {
  Future<Either<Failure, PagedResult<PokemonName>>> searchPokemonNames({
    required String query,
    required int page,
    int perPage = 30,
  });
  Future<Either<Failure, Pokemon>> getPokemonDetails({required String name});
}
