import 'package:flutter_pokemon_injectable/features/domain/model/pokemon_name.dart';
import 'package:json_annotation/json_annotation.dart';
part 'pokemon_name_data.g.dart';

@JsonSerializable(createToJson: false)
class PokemonNameModel {
  const PokemonNameModel({
    required this.name,
    required this.url,
  });
  final String name;
  final String url;
  factory PokemonNameModel.fromJson(Map<String, dynamic> json) => _$PokemonNameModelFromJson(json);
  PokemonName toEntity() => PokemonName(name: name);
}

@JsonSerializable(createToJson: false)
class SpeciesPageModel {
  const SpeciesPageModel({
    required this.count,
    required this.results,
  });
  final int count;
  final List<PokemonNameModel> results;
  factory SpeciesPageModel.fromJson(Map<String, dynamic> json) => _$SpeciesPageModelFromJson(json);
}
