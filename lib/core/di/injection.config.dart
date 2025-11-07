// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: unnecessary_lambdas
// ignore_for_file: lines_longer_than_80_chars
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i3;
import 'package:flutter_pokemon_injectable/core/di/injection.dart' as _i11;
import 'package:flutter_pokemon_injectable/features/data/datasources/pokemon_api_client.dart'
    as _i4;
import 'package:flutter_pokemon_injectable/features/data/datasources/pokemon_remote_data_source.dart'
    as _i5;
import 'package:flutter_pokemon_injectable/features/data/datasources/pokemon_remote_data_source_impl.dart'
    as _i6;
import 'package:flutter_pokemon_injectable/features/data/repositories/default_pokemons_repository.dart'
    as _i8;
import 'package:flutter_pokemon_injectable/features/domain/repositories/pokemon_repository.dart'
    as _i7;
import 'package:flutter_pokemon_injectable/features/domain/usecases/get_pokemon_details.dart'
    as _i10;
import 'package:flutter_pokemon_injectable/features/domain/usecases/search_pokemon_names.dart'
    as _i9;
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i1.GetIt init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i3.Dio>(() => registerModule.dio());
    gh.lazySingleton<_i4.PokemonApiClient>(
        () => _i4.PokemonApiClient(gh<_i3.Dio>()));
    gh.lazySingleton<_i5.PokemonRemoteDataSource>(
        () => _i6.PokemonRemoteDataSourceImpl(gh<_i4.PokemonApiClient>()));
    gh.lazySingleton<_i7.PokemonRepository>(
        () => _i8.DefaultPokemonsRepository(gh<_i5.PokemonRemoteDataSource>()));
    gh.lazySingleton<_i9.SearchPokemonNames>(
        () => _i9.SearchPokemonNames(gh<_i7.PokemonRepository>()));
    gh.lazySingleton<_i10.GetPokemonDetails>(
        () => _i10.GetPokemonDetails(gh<_i7.PokemonRepository>()));
    return this;
  }
}

class _$RegisterModule extends _i11.RegisterModule {}
