// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_name.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PokemonName {
  String get name => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $PokemonNameCopyWith<PokemonName> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonNameCopyWith<$Res> {
  factory $PokemonNameCopyWith(
          PokemonName value, $Res Function(PokemonName) then) =
      _$PokemonNameCopyWithImpl<$Res, PokemonName>;
  @useResult
  $Res call({String name});
}

/// @nodoc
class _$PokemonNameCopyWithImpl<$Res, $Val extends PokemonName>
    implements $PokemonNameCopyWith<$Res> {
  _$PokemonNameCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PokemonNameImplCopyWith<$Res>
    implements $PokemonNameCopyWith<$Res> {
  factory _$$PokemonNameImplCopyWith(
          _$PokemonNameImpl value, $Res Function(_$PokemonNameImpl) then) =
      __$$PokemonNameImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name});
}

/// @nodoc
class __$$PokemonNameImplCopyWithImpl<$Res>
    extends _$PokemonNameCopyWithImpl<$Res, _$PokemonNameImpl>
    implements _$$PokemonNameImplCopyWith<$Res> {
  __$$PokemonNameImplCopyWithImpl(
      _$PokemonNameImpl _value, $Res Function(_$PokemonNameImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_$PokemonNameImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$PokemonNameImpl implements _PokemonName {
  const _$PokemonNameImpl({required this.name});

  @override
  final String name;

  @override
  String toString() {
    return 'PokemonName(name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonNameImpl &&
            (identical(other.name, name) || other.name == name));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonNameImplCopyWith<_$PokemonNameImpl> get copyWith =>
      __$$PokemonNameImplCopyWithImpl<_$PokemonNameImpl>(this, _$identity);
}

abstract class _PokemonName implements PokemonName {
  const factory _PokemonName({required final String name}) = _$PokemonNameImpl;

  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$PokemonNameImplCopyWith<_$PokemonNameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
