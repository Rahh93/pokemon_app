// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonData _$PokemonDataFromJson(Map<String, dynamic> json) => PokemonData(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      height: (json['height'] as num).toInt(),
      weight: (json['weight'] as num).toInt(),
      baseExperience: (json['baseExperience'] as num?)?.toInt(),
      types: (json['types'] as List<dynamic>)
          .map((e) => TypeSlotModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      sprites: SpritesModel.fromJson(json['sprites'] as Map<String, dynamic>),
    );

TypeSlotModel _$TypeSlotModelFromJson(Map<String, dynamic> json) =>
    TypeSlotModel(
      slot: (json['slot'] as num).toInt(),
      type: NamedApiResource.fromJson(json['type'] as Map<String, dynamic>),
    );

NamedApiResource _$NamedApiResourceFromJson(Map<String, dynamic> json) =>
    NamedApiResource(
      name: json['name'] as String,
      url: json['url'] as String,
    );

SpritesModel _$SpritesModelFromJson(Map<String, dynamic> json) => SpritesModel(
      frontDefault: json['front_default'] as String?,
      other: json['other'] == null
          ? null
          : OtherSpritesModel.fromJson(json['other'] as Map<String, dynamic>),
    );

OtherSpritesModel _$OtherSpritesModelFromJson(Map<String, dynamic> json) =>
    OtherSpritesModel(
      officialArtwork: json['official-artwork'] == null
          ? null
          : OfficialArtworkModel.fromJson(
              json['official-artwork'] as Map<String, dynamic>),
    );

OfficialArtworkModel _$OfficialArtworkModelFromJson(
        Map<String, dynamic> json) =>
    OfficialArtworkModel(
      frontDefault: json['front_default'] as String?,
    );
