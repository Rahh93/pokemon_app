import 'package:bloc/bloc.dart';
import 'package:flutter_pokemon_injectable/core/error/failures.dart';
import 'package:flutter_pokemon_injectable/features/domain/model/pokemon_name.dart';
import 'package:flutter_pokemon_injectable/features/domain/usecases/search_pokemon_names.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemons_page_bloc.freezed.dart';
part 'pokemons_page_event.dart';
part 'pokemons_page_state.dart';

class PokemonsPageBloc extends Bloc<PokemonsPageEvent, PokemonsPageState> {
  PokemonsPageBloc(this._search) : super(const PokemonsPageState.initial()) {
    on<_QueryChanged>(_onQuery);
    on<_NextPage>(_onNext);
    on<_Refresh>(_onRefresh);
  }
  final SearchPokemonNames _search;
  static const _perPage = 30;

  Future<void> _onQuery(_QueryChanged e, Emitter<PokemonsPageState> emit) async {
    emit(const PokemonsPageState.loading());
    final result = await _search(SearchParams(query: e.query, page: 1, perPage: _perPage));
    result.fold(
      (error) => emit(PokemonsPageState.error(error)),
      (success) => emit(PokemonsPageState.success(
        query: e.query,
        items: success.items,
        total: success.totalCount,
        page: 1,
        isPaginating: false,
        hasMore: success.items.length < success.totalCount,
      )),
    );
  }

  Future<void> _onNext(_NextPage e, Emitter<PokemonsPageState> emit) async {
    final currentState = state;

    if (currentState is _Success && currentState.isPaginating == false && currentState.hasMore) {
      emit(currentState.copyWith(isPaginating: true));
      final nextPage = currentState.page + 1;
      final result = await _search(SearchParams(
        query: currentState.query,
        page: nextPage,
        perPage: _perPage,
      ));
      result.fold(
        (error) => emit(PokemonsPageState.error(error)),
        (success) => emit(currentState.copyWith(
          page: nextPage,
          isPaginating: false,
          items: [...currentState.items, ...success.items],
          hasMore: currentState.items.length + success.items.length < success.totalCount,
        )),
      );
    }
  }

  Future<void> _onRefresh(_Refresh e, Emitter<PokemonsPageState> emit) async {
    final currentState = state;
    final query = currentState is _Success ? currentState.query : '';
    add(PokemonsPageEvent.queryChanged(query));
  }
}
