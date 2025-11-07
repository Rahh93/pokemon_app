import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:flutter_pokemon_injectable/core/error/failures.dart';
import 'package:flutter_pokemon_injectable/core/utils/paged_result.dart';
import 'package:flutter_pokemon_injectable/features/domain/model/pokemon_name.dart';
import 'package:flutter_pokemon_injectable/features/domain/repositories/pokemon_repository.dart';
import 'package:flutter_pokemon_injectable/features/domain/usecases/search_pokemon_names.dart';

@GenerateMocks([PokemonRepository])
import 'search_pokemon_names_test.mocks.dart';

void main() {
  late MockPokemonRepository repo;
  late SearchPokemonNames usecase;

  setUp(() {
    repo = MockPokemonRepository();
    usecase = SearchPokemonNames(repo);
  });

  test('forwards call to repository with same params', () async {
    const params = SearchParams(query: 'bul', page: 1, perPage: 30);

    when(repo.searchPokemonNames(query: 'bul', page: 1, perPage: 30))
        .thenAnswer((_) async => Right(PagedResult(items: const [PokemonName(name: 'bulbasaur')], totalCount: 1)));

    final result = await usecase(params);

    expect(result.isRight(), true);

    verify(repo.searchPokemonNames(query: 'bul', page: 1, perPage: 30)).called(1);
    verifyNoMoreInteractions(repo);
  });

  test('returns Left(Failure) when repo fails', () async {
    const params = SearchParams(query: 'x', page: 1, perPage: 30);

    when(repo.searchPokemonNames(query: 'x', page: 1, perPage: 30))
        .thenAnswer((_) async => const Left(NetworkFailure('offline')));

    final result = await usecase(params);

    expect(result, const Left(NetworkFailure('offline')));
  });
}
