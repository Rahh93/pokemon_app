part of 'pokemons_page_bloc.dart';

@freezed
class PokemonsPageState with _$PokemonsPageState {
  const factory PokemonsPageState.initial() = _Initial;
  const factory PokemonsPageState.loading() = _Loading;
  const factory PokemonsPageState.success({
    @Default('') String query,
    required List<PokemonName> items,
    required int total,
    @Default(1) int page,
    @Default(false) bool isPaginating,
    @Default(true) bool hasMore,
  }) = _Success;
  const factory PokemonsPageState.error(Failure failure) = _Error;
}
