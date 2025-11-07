import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_pokemon_injectable/features/presentation/pokemon_details/bloc/pokemon_details_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:flutter_pokemon_injectable/core/error/failures.dart';
import 'package:flutter_pokemon_injectable/features/domain/model/pokemon.dart';
import 'package:flutter_pokemon_injectable/features/domain/usecases/get_pokemon_details.dart';

import 'pokemon_details_bloc_test.mocks.dart';

@GenerateMocks([GetPokemonDetails])
void main() {
  late MockGetPokemonDetails mockGetDetails;
  late PokemonDetailsBloc bloc;

  bool isLoading(PokemonDetailsState s) => s.maybeWhen(loading: () => true, orElse: () => false);

  setUp(() {
    mockGetDetails = MockGetPokemonDetails();
    bloc = PokemonDetailsBloc(mockGetDetails);
  });

  tearDown(() async {
    await bloc.close();
  });

  group('DetailsBloc', () {
    blocTest<PokemonDetailsBloc, PokemonDetailsState>(
      'emits [loading, success] on load(name)',
      build: () {
        when(
          mockGetDetails(argThat(
            isA<PokemonParams>().having((p) => p.name, 'name', 'pikachu'),
          )),
        ).thenAnswer(
          (_) async => Right(
            const Pokemon(
              id: 25,
              name: 'pikachu',
              imageUrl: 'https://img.example/pikachu.png',
              types: ['electric'],
              height: 4,
              weight: 60,
              baseExperience: 112,
            ),
          ),
        );
        return bloc;
      },
      act: (b) => b.add(const PokemonDetailsEvent.load('pikachu')),
      expect: () => [
        predicate<PokemonDetailsState>(isLoading),
        predicate<PokemonDetailsState>((s) => s.maybeWhen(
              success: (p) => p.name == 'pikachu' && p.id == 25 && p.types.contains('electric'),
              orElse: () => false,
            )),
      ],
      verify: (_) {
        verify(
          mockGetDetails(argThat(
            isA<PokemonParams>().having((p) => p.name, 'name', 'pikachu'),
          )),
        ).called(1);
      },
    );

    blocTest<PokemonDetailsBloc, PokemonDetailsState>(
      'emits [loading, error] on failure',
      build: () {
        when(mockGetDetails(any)).thenAnswer((_) async => const Left(Failure.server('500')));
        return bloc;
      },
      act: (b) => b.add(const PokemonDetailsEvent.load('missingno')),
      expect: () => [
        predicate<PokemonDetailsState>(isLoading),
        predicate<PokemonDetailsState>(
          (s) => s.maybeWhen(error: (_) => true, orElse: () => false),
        ),
      ],
      verify: (_) {
        verify(
          mockGetDetails(argThat(
            isA<PokemonParams>().having((p) => p.name, 'name', 'missingno'),
          )),
        ).called(1);
      },
    );
  });
}
