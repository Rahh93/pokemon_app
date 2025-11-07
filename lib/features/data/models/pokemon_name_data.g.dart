// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_name_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonNameModel _$PokemonNameModelFromJson(Map<String, dynamic> json) =>
    PokemonNameModel(
      name: json['name'] as String,
      url: json['url'] as String,
    );

SpeciesPageModel _$SpeciesPageModelFromJson(Map<String, dynamic> json) =>
    SpeciesPageModel(
      count: (json['count'] as num).toInt(),
      results: (json['results'] as List<dynamic>)
          .map((e) => PokemonNameModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
