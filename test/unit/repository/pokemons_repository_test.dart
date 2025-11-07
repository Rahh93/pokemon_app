import 'package:flutter_pokemon_injectable/features/data/repositories/default_pokemons_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_pokemon_injectable/core/error/failures.dart';
import 'package:flutter_pokemon_injectable/core/utils/paged_result.dart';
import 'package:flutter_pokemon_injectable/features/domain/model/pokemon.dart';
import 'package:flutter_pokemon_injectable/features/domain/model/pokemon_name.dart';
import 'package:flutter_pokemon_injectable/features/domain/repositories/pokemon_repository.dart';
import 'package:flutter_pokemon_injectable/features/data/datasources/pokemon_remote_data_source.dart';
import 'package:flutter_pokemon_injectable/features/data/models/pokemon_name_data.dart';
import 'package:flutter_pokemon_injectable/features/data/models/pokemon_data.dart';

@GenerateMocks([PokemonRemoteDataSource])
import 'pokemons_repository_test.mocks.dart';

void main() {
  late MockPokemonRemoteDataSource remote;
  late PokemonRepository repository;

  setUp(() {
    remote = MockPokemonRemoteDataSource();
    repository = DefaultPokemonsRepository(remote);
  });

  group('searchPokemonNames', () {
    test('returns Right with filtered items when remote succeeds', () async {
      when(remote.fetchSpeciesPage(offset: 0, limit: 30)).thenAnswer(
        (_) async => SpeciesPageModel(
          count: 3,
          results: const [
            PokemonNameModel(name: 'bulbasaur', url: ''),
            PokemonNameModel(name: 'ivysaur', url: ''),
            PokemonNameModel(name: 'charmander', url: ''),
          ],
        ),
      );

      final res = await repository.searchPokemonNames(
        query: 'saur',
        page: 1,
        perPage: 30,
      );

      expect(res.isRight(), true);
      res.fold(
        (_) => fail('Should be Right'),
        (PagedResult<PokemonName> r) {
          expect(r.totalCount, 3);
          expect(r.items.map((e) => e.name).toList(), ['bulbasaur', 'ivysaur']);
        },
      );

      verify(remote.fetchSpeciesPage(offset: 0, limit: 30)).called(1);
      verifyNoMoreInteractions(remote);
    });

    test('returns Left(UnknownFailure) when remote throws unexpected', () async {
      when(remote.fetchSpeciesPage(offset: 0, limit: 30)).thenThrow(Exception('boom'));

      final res = await repository.searchPokemonNames(
        query: 'x',
        page: 1,
        perPage: 30,
      );

      expect(
        res.fold((l) => l, (r) => null),
        isA<UnknownFailure>()
            // opcjonalnie: jeśli chcesz przy okazji sprawdzić, że message istnieje
            .having((f) => f.message, 'message', anyOf(isNull, contains('boom'))),
      );
    });
  });

  group('getPokemonDetails', () {
    test('returns Right with mapped Pokemon entity when remote succeeds', () async {
      when(remote.fetchPokemonDetails(name: 'pikachu')).thenAnswer(
        (_) async => const PokemonData(
          id: 25,
          name: 'pikachu',
          height: 4,
          weight: 60,
          baseExperience: 112,
          types: [
            TypeSlotModel(
              slot: 1,
              type: NamedApiResource(name: 'electric', url: ''),
            ),
          ],
          sprites: SpritesModel(
            frontDefault: null,
            other: OtherSpritesModel(
              officialArtwork: OfficialArtworkModel(
                frontDefault: 'https://img.example/pikachu.png',
              ),
            ),
          ),
        ),
      );

      final res = await repository.getPokemonDetails(name: 'pikachu');

      expect(res.isRight(), true);
      res.fold(
        (_) => fail('Should be Right'),
        (Pokemon p) {
          expect(p.id, 25);
          expect(p.name, 'pikachu');
          expect(p.types, ['electric']);
          expect(p.imageUrl, contains('pikachu.png'));
        },
      );

      verify(remote.fetchPokemonDetails(name: 'pikachu')).called(1);
      verifyNoMoreInteractions(remote);
    });

    test('returns Left(UnknownFailure) when remote throws', () async {
      when(remote.fetchPokemonDetails(name: 'pikachu')).thenThrow(Exception('nope'));

      final res = await repository.getPokemonDetails(name: 'pikachu');

      expect(
        res.fold((l) => l, (r) => null),
        isA<UnknownFailure>().having((f) => f.message, 'message', anyOf(isNull, contains('nope'))),
      );
    });
  });
}
