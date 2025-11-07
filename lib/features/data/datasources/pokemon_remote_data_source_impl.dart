import 'package:dio/dio.dart';
import 'package:flutter_pokemon_injectable/features/data/models/pokemon_data.dart';
import 'package:flutter_pokemon_injectable/features/data/models/pokemon_name_data.dart';
import 'package:injectable/injectable.dart';

import 'pokemon_api_client.dart';
import 'pokemon_remote_data_source.dart';

@LazySingleton(as: PokemonRemoteDataSource)
class PokemonRemoteDataSourceImpl implements PokemonRemoteDataSource {
  PokemonRemoteDataSourceImpl(this._client);

  final PokemonApiClient _client;

  @override
  Future<SpeciesPageModel> fetchSpeciesPage({
    required int offset,
    required int limit,
  }) async {
    try {
      final json = await _client.getPokemonList(offset: offset, limit: limit);
      return SpeciesPageModel.fromJson(json);
    } on DioException {
      rethrow;
    }
  }

  @override
  Future<PokemonData> fetchPokemonDetails({
    required String name,
  }) async {
    try {
      final json = await _client.getPokemonByName(name.toLowerCase());
      return PokemonData.fromJson(json);
    } on DioException {
      rethrow;
    }
  }
}
