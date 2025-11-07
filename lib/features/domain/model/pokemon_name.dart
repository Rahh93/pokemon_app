import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_name.freezed.dart';

@freezed
class PokemonName with _$PokemonName {
  const factory PokemonName({
    required String name,
  }) = _PokemonName;
}
