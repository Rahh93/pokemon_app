part of 'pokemons_page_bloc.dart';

@freezed
class PokemonsPageEvent with _$PokemonsPageEvent {
  const factory PokemonsPageEvent.queryChanged(String query) = _QueryChanged;
  const factory PokemonsPageEvent.nextPage() = _NextPage;
  const factory PokemonsPageEvent.refresh() = _Refresh;
}
