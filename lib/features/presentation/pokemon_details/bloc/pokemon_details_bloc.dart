import 'package:bloc/bloc.dart';
import 'package:flutter_pokemon_injectable/core/error/failures.dart';
import 'package:flutter_pokemon_injectable/features/domain/model/pokemon.dart';
import 'package:flutter_pokemon_injectable/features/domain/usecases/get_pokemon_details.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_details_bloc.freezed.dart';
part 'pokemon_details_event.dart';
part 'pokemon_details_state.dart';

class PokemonDetailsBloc extends Bloc<PokemonDetailsEvent, PokemonDetailsState> {
  PokemonDetailsBloc(this._getPokemonDetails) : super(const PokemonDetailsState.initial()) {
    on<_Load>(_onLoad);
  }
  final GetPokemonDetails _getPokemonDetails;

  Future<void> _onLoad(_Load e, Emitter<PokemonDetailsState> emit) async {
    emit(const PokemonDetailsState.loading());
    final result = await _getPokemonDetails(PokemonParams(name: e.name));
    result.fold(
      (error) => emit(PokemonDetailsState.error(error)),
      (succes) => emit(PokemonDetailsState.success(succes)),
    );
  }
}
