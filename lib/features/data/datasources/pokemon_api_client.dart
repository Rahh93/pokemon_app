import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class PokemonApiClient {
  PokemonApiClient(this._dio);

  final Dio _dio;
  static const _base = 'https://pokeapi.co/api/v2';

  Future<Map<String, dynamic>> getPokemonList({
    required int offset,
    required int limit,
  }) async {
    final res = await _dio.get(
      '$_base/pokemon',
      queryParameters: {'offset': offset, 'limit': limit},
      options: Options(responseType: ResponseType.json),
    );
    if (res.data is Map<String, dynamic>) {
      return res.data as Map<String, dynamic>;
    }
    throw DioException(
      requestOptions: res.requestOptions,
      response: res,
      error: 'Unexpected response body',
    );
  }

  Future<Map<String, dynamic>> getPokemonByName(String name) async {
    final res = await _dio.get(
      '$_base/pokemon/$name',
      options: Options(responseType: ResponseType.json),
    );
    if (res.data is Map<String, dynamic>) {
      return res.data as Map<String, dynamic>;
    }
    throw DioException(
      requestOptions: res.requestOptions,
      response: res,
      error: 'Unexpected response body',
    );
  }
}
