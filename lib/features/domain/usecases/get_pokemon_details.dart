import 'package:dartz/dartz.dart';
import 'package:flutter_pokemon_injectable/core/error/failures.dart';
import 'package:flutter_pokemon_injectable/core/usecase.dart';
import 'package:flutter_pokemon_injectable/features/domain/model/pokemon.dart';
import 'package:flutter_pokemon_injectable/features/domain/repositories/pokemon_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetPokemonDetails implements UseCase<Pokemon, PokemonParams> {
  GetPokemonDetails(this.repo);
  final PokemonRepository repo;
  @override
  Future<Either<Failure, Pokemon>> call(PokemonParams params) {
    return repo.getPokemonDetails(name: params.name);
  }
}

class PokemonParams {
  const PokemonParams({required this.name});
  final String name;
}
