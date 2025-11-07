import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_pokemon_injectable/core/error/failures.dart';
import 'package:flutter_pokemon_injectable/core/utils/paged_result.dart';
import 'package:flutter_pokemon_injectable/features/domain/model/pokemon.dart';
import 'package:flutter_pokemon_injectable/features/domain/model/pokemon_name.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repositories/pokemon_repository.dart';

import '../datasources/pokemon_remote_data_source.dart';

@LazySingleton(as: PokemonRepository)
class DefaultPokemonsRepository implements PokemonRepository {
  DefaultPokemonsRepository(this._remote);

  final PokemonRemoteDataSource _remote;

  @override
  Future<Either<Failure, PagedResult<PokemonName>>> searchPokemonNames({
    required String query,
    required int page,
    int perPage = 30,
  }) async {
    try {
      final offset = (page - 1) * perPage;
      final pageModel = await _remote.fetchSpeciesPage(offset: offset, limit: perPage);

      final filtered =
          pageModel.results.where((m) => m.name.contains(query.toLowerCase())).map((m) => m.toEntity()).toList();

      return Right(PagedResult(items: filtered, totalCount: pageModel.count));
    } on DioException catch (e) {
      if (e.type == DioExceptionType.badResponse) {
        return Left(Failure.server('${e.response?.statusCode ?? ''} ${e.message ?? ''}'.trim()));
      }
      return Left(Failure.network(e.message));
    } catch (e) {
      return Left(Failure.unknown(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Pokemon>> getPokemonDetails({
    required String name,
  }) async {
    try {
      final model = await _remote.fetchPokemonDetails(name: name);
      return Right(model.toEntity());
    } on DioException catch (e) {
      if (e.type == DioExceptionType.badResponse) {
        return Left(Failure.server('${e.response?.statusCode ?? ''} ${e.message ?? ''}'.trim()));
      }
      return Left(Failure.network(e.message));
    } catch (e) {
      return Left(Failure.unknown(e.toString()));
    }
  }
}
