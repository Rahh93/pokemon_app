import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:flutter_pokemon_injectable/core/error/failures.dart';
import 'package:flutter_pokemon_injectable/features/domain/model/pokemon.dart';
import 'package:flutter_pokemon_injectable/features/domain/repositories/pokemon_repository.dart';
import 'package:flutter_pokemon_injectable/features/domain/usecases/get_pokemon_details.dart';

@GenerateMocks([PokemonRepository])
import 'get_pokemon_details_test.mocks.dart';

void main() {
  late MockPokemonRepository repo;
  late GetPokemonDetails usecase;

  setUp(() {
    repo = MockPokemonRepository();
    usecase = GetPokemonDetails(repo);
  });

  test('forwards call to repository with same parameter', () async {
    const params = PokemonParams(name: 'pikachu');

    when(repo.getPokemonDetails(name: 'pikachu')).thenAnswer(
      (_) async => Right(const Pokemon(
        id: 25,
        name: 'pikachu',
        imageUrl: 'url',
        types: ['electric'],
        height: 4,
        weight: 60,
        baseExperience: 112,
      )),
    );

    final result = await usecase(params);

    expect(result.isRight(), true);
    verify(repo.getPokemonDetails(name: 'pikachu')).called(1);
    verifyNoMoreInteractions(repo);
  });

  test('returns Left when repo fails', () async {
    const params = PokemonParams(name: 'pikachu');

    when(repo.getPokemonDetails(name: 'pikachu')).thenAnswer((_) async => const Left(UnknownFailure()));

    final result = await usecase(params);

    expect(result, const Left(UnknownFailure()));
  });
}
