import 'package:dartz/dartz.dart';
import 'package:flutter_pokemon_injectable/core/error/failures.dart';
import 'package:flutter_pokemon_injectable/core/usecase.dart';
import 'package:flutter_pokemon_injectable/core/utils/paged_result.dart';
import 'package:flutter_pokemon_injectable/features/domain/model/pokemon_name.dart';
import 'package:flutter_pokemon_injectable/features/domain/repositories/pokemon_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SearchPokemonNames implements UseCase<PagedResult<PokemonName>, SearchParams> {
  SearchPokemonNames(this.repo);
  final PokemonRepository repo;
  @override
  Future<Either<Failure, PagedResult<PokemonName>>> call(SearchParams params) {
    return repo.searchPokemonNames(query: params.query, page: params.page, perPage: params.perPage);
  }
}

class SearchParams {
  const SearchParams({required this.query, this.page = 1, this.perPage = 30});
  final String query;
  final int page;
  final int perPage;
}
