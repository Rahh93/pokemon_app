import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_pokemon_injectable/features/presentation/pokemons/bloc/pokemons_page_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:flutter_pokemon_injectable/core/error/failures.dart';
import 'package:flutter_pokemon_injectable/core/utils/paged_result.dart';
import 'package:flutter_pokemon_injectable/features/domain/model/pokemon_name.dart';
import 'package:flutter_pokemon_injectable/features/domain/usecases/search_pokemon_names.dart';

import 'pokemons_bloc_test.mocks.dart';

@GenerateMocks([SearchPokemonNames])
void main() {
  late MockSearchPokemonNames mockSearch;
  late PokemonsPageBloc bloc;

  bool _isLoading(PokemonsPageState s) => s.maybeWhen(loading: () => true, orElse: () => false);

  bool _isError(PokemonsPageState s) => s.maybeWhen(error: (_) => true, orElse: () => false);

  bool _isSuccessWith({
    required PokemonsPageState state,
    required int items,
    int? page,
    bool? hasMore,
    bool? isPaginating,
  }) {
    return state.maybeWhen(
      success: (query, list, total, p, ip, hm) {
        final okItems = list.length == items;
        final okPage = page == null || p == page;
        final okMore = hasMore == null || hm == hasMore;
        final okPag = isPaginating == null || ip == isPaginating;
        return okItems && okPage && okMore && okPag;
      },
      orElse: () => false,
    );
  }

  setUp(() {
    mockSearch = MockSearchPokemonNames();
    bloc = PokemonsPageBloc(mockSearch);
  });

  tearDown(() async {
    await bloc.close();
  });

  group('PokemonsPageBloc', () {
    blocTest<PokemonsPageBloc, PokemonsPageState>(
      'emits [loading, success] for queryChanged',
      build: () {
        when(mockSearch(any)).thenAnswer(
          (_) async => Right(
            PagedResult<PokemonName>(
              items: const [PokemonName(name: 'bulbasaur')],
              totalCount: 1,
            ),
          ),
        );
        return bloc;
      },
      act: (b) => b.add(const PokemonsPageEvent.queryChanged('bul')),
      expect: () => [
        predicate<PokemonsPageState>(_isLoading),
        predicate<PokemonsPageState>((s) => _isSuccessWith(state: s, items: 1, page: 1, hasMore: false)),
      ],
      verify: (_) {
        verify(
          mockSearch(argThat(
            isA<SearchParams>()
                .having((p) => p.query, 'query', 'bul')
                .having((p) => p.page, 'page', 1)
                .having((p) => p.perPage, 'perPage', 30),
          )),
        ).called(1);
      },
    );

    blocTest<PokemonsPageBloc, PokemonsPageState>(
      'loads next page when hasMore',
      build: () {
        when(mockSearch(argThat(
          isA<SearchParams>().having((p) => p.query, 'query', 'pi').having((p) => p.page, 'page', 1),
        ))).thenAnswer(
          (_) async => Right(
            PagedResult<PokemonName>(
              items: const [PokemonName(name: 'pikachu')],
              totalCount: 2,
            ),
          ),
        );
        when(mockSearch(argThat(
          isA<SearchParams>().having((p) => p.query, 'query', 'pi').having((p) => p.page, 'page', 2),
        ))).thenAnswer(
          (_) async => Right(
            PagedResult<PokemonName>(
              items: const [PokemonName(name: 'pidgey')],
              totalCount: 2,
            ),
          ),
        );

        return bloc;
      },
      act: (b) async {
        b.add(const PokemonsPageEvent.queryChanged('pi'));
        await Future<void>.delayed(const Duration(milliseconds: 1));
        b.add(const PokemonsPageEvent.nextPage());
      },
      expect: () => [
        predicate<PokemonsPageState>(
          (s) => s.maybeWhen(loading: () => true, orElse: () => false),
        ),
        predicate<PokemonsPageState>(
          (s) => s.maybeWhen(
            success: (q, items, total, page, isPaginating, hasMore) =>
                items.length == 1 && page == 1 && hasMore == true && isPaginating == false,
            orElse: () => false,
          ),
        ),
        predicate<PokemonsPageState>(
          (s) => s.maybeWhen(
            success: (q, items, total, page, isPaginating, hasMore) =>
                items.length == 1 && page == 1 && hasMore == true && isPaginating == true,
            orElse: () => false,
          ),
        ),
        predicate<PokemonsPageState>(
          (s) => s.maybeWhen(
            success: (q, items, total, page, isPaginating, hasMore) =>
                items.length == 2 && page == 2 && hasMore == false && isPaginating == false,
            orElse: () => false,
          ),
        ),
      ],
      verify: (_) {
        verify(
          mockSearch(argThat(
            isA<SearchParams>()
                .having((p) => p.query, 'query', 'pi')
                .having((p) => p.page, 'page', 1)
                .having((p) => p.perPage, 'perPage', 30),
          )),
        ).called(1);
        verify(
          mockSearch(argThat(
            isA<SearchParams>()
                .having((p) => p.query, 'query', 'pi')
                .having((p) => p.page, 'page', 2)
                .having((p) => p.perPage, 'perPage', 30),
          )),
        ).called(1);
      },
    );

    blocTest<PokemonsPageBloc, PokemonsPageState>(
      'emits [loading, error] when usecase fails',
      build: () {
        when(mockSearch(any)).thenAnswer((_) async => const Left(Failure.network('oops')));
        return bloc;
      },
      act: (b) => b.add(const PokemonsPageEvent.queryChanged('x')),
      expect: () => [
        predicate<PokemonsPageState>(_isLoading),
        predicate<PokemonsPageState>(_isError),
      ],
    );
  });
}
