import 'package:flutter_pokemon_injectable/features/domain/model/pokemon.dart';
import 'package:json_annotation/json_annotation.dart';
part 'pokemon_data.g.dart';

@JsonSerializable(createToJson: false)
class PokemonData {
  const PokemonData({
    required this.id,
    required this.name,
    required this.height,
    required this.weight,
    required this.baseExperience,
    required this.types,
    required this.sprites,
  });
  final int id;
  final String name;
  final int height;
  final int weight;
  final int? baseExperience;
  final List<TypeSlotModel> types;
  final SpritesModel sprites;
  factory PokemonData.fromJson(Map<String, dynamic> json) => _$PokemonDataFromJson(json);
  Pokemon toEntity() => Pokemon(
        id: id,
        name: name,
        height: height,
        weight: weight,
        baseExperience: baseExperience,
        types: types.map((e) => e.type.name).toList(),
        imageUrl: sprites.officialArtwork ?? sprites.frontDefault ?? '',
      );
}

@JsonSerializable(createToJson: false)
class TypeSlotModel {
  const TypeSlotModel({
    required this.slot,
    required this.type,
  });
  final int slot;
  final NamedApiResource type;
  factory TypeSlotModel.fromJson(Map<String, dynamic> json) => _$TypeSlotModelFromJson(json);
}

@JsonSerializable(createToJson: false)
class NamedApiResource {
  const NamedApiResource({
    required this.name,
    required this.url,
  });
  final String name;
  final String url;
  factory NamedApiResource.fromJson(Map<String, dynamic> json) => _$NamedApiResourceFromJson(json);
}

@JsonSerializable(createToJson: false)
class SpritesModel {
  const SpritesModel({
    required this.frontDefault,
    required this.other,
  });
  @JsonKey(name: 'front_default')
  final String? frontDefault;
  final OtherSpritesModel? other;
  String? get officialArtwork => other?.officialArtwork?.frontDefault;
  factory SpritesModel.fromJson(Map<String, dynamic> json) => _$SpritesModelFromJson(json);
}

@JsonSerializable(createToJson: false)
class OtherSpritesModel {
  const OtherSpritesModel({required this.officialArtwork});
  @JsonKey(name: 'official-artwork')
  final OfficialArtworkModel? officialArtwork;
  factory OtherSpritesModel.fromJson(Map<String, dynamic> json) => _$OtherSpritesModelFromJson(json);
}

@JsonSerializable(createToJson: false)
class OfficialArtworkModel {
  const OfficialArtworkModel({required this.frontDefault});
  @JsonKey(name: 'front_default')
  final String? frontDefault;
  factory OfficialArtworkModel.fromJson(Map<String, dynamic> json) => _$OfficialArtworkModelFromJson(json);
}
