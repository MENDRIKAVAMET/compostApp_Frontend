// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bac_compost.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BacCompost _$BacCompostFromJson(Map<String, dynamic> json) {
  return _BacCompost.fromJson(json);
}

/// @nodoc
mixin _$BacCompost {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'compost_id')
  String get compostId => throw _privateConstructorUsedError;
  String get nom => throw _privateConstructorUsedError;
  @JsonKey(name: 'capacite_kg')
  double? get capaciteKg => throw _privateConstructorUsedError;
  String get statut => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this BacCompost to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BacCompost
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BacCompostCopyWith<BacCompost> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BacCompostCopyWith<$Res> {
  factory $BacCompostCopyWith(
          BacCompost value, $Res Function(BacCompost) then) =
      _$BacCompostCopyWithImpl<$Res, BacCompost>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'compost_id') String compostId,
      String nom,
      @JsonKey(name: 'capacite_kg') double? capaciteKg,
      String statut,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class _$BacCompostCopyWithImpl<$Res, $Val extends BacCompost>
    implements $BacCompostCopyWith<$Res> {
  _$BacCompostCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BacCompost
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? compostId = null,
    Object? nom = null,
    Object? capaciteKg = freezed,
    Object? statut = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      compostId: null == compostId
          ? _value.compostId
          : compostId // ignore: cast_nullable_to_non_nullable
              as String,
      nom: null == nom
          ? _value.nom
          : nom // ignore: cast_nullable_to_non_nullable
              as String,
      capaciteKg: freezed == capaciteKg
          ? _value.capaciteKg
          : capaciteKg // ignore: cast_nullable_to_non_nullable
              as double?,
      statut: null == statut
          ? _value.statut
          : statut // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BacCompostImplCopyWith<$Res>
    implements $BacCompostCopyWith<$Res> {
  factory _$$BacCompostImplCopyWith(
          _$BacCompostImpl value, $Res Function(_$BacCompostImpl) then) =
      __$$BacCompostImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'compost_id') String compostId,
      String nom,
      @JsonKey(name: 'capacite_kg') double? capaciteKg,
      String statut,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class __$$BacCompostImplCopyWithImpl<$Res>
    extends _$BacCompostCopyWithImpl<$Res, _$BacCompostImpl>
    implements _$$BacCompostImplCopyWith<$Res> {
  __$$BacCompostImplCopyWithImpl(
      _$BacCompostImpl _value, $Res Function(_$BacCompostImpl) _then)
      : super(_value, _then);

  /// Create a copy of BacCompost
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? compostId = null,
    Object? nom = null,
    Object? capaciteKg = freezed,
    Object? statut = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$BacCompostImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      compostId: null == compostId
          ? _value.compostId
          : compostId // ignore: cast_nullable_to_non_nullable
              as String,
      nom: null == nom
          ? _value.nom
          : nom // ignore: cast_nullable_to_non_nullable
              as String,
      capaciteKg: freezed == capaciteKg
          ? _value.capaciteKg
          : capaciteKg // ignore: cast_nullable_to_non_nullable
              as double?,
      statut: null == statut
          ? _value.statut
          : statut // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BacCompostImpl implements _BacCompost {
  const _$BacCompostImpl(
      {required this.id,
      @JsonKey(name: 'compost_id') required this.compostId,
      required this.nom,
      @JsonKey(name: 'capacite_kg') this.capaciteKg,
      required this.statut,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt});

  factory _$BacCompostImpl.fromJson(Map<String, dynamic> json) =>
      _$$BacCompostImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'compost_id')
  final String compostId;
  @override
  final String nom;
  @override
  @JsonKey(name: 'capacite_kg')
  final double? capaciteKg;
  @override
  final String statut;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @override
  String toString() {
    return 'BacCompost(id: $id, compostId: $compostId, nom: $nom, capaciteKg: $capaciteKg, statut: $statut, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BacCompostImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.compostId, compostId) ||
                other.compostId == compostId) &&
            (identical(other.nom, nom) || other.nom == nom) &&
            (identical(other.capaciteKg, capaciteKg) ||
                other.capaciteKg == capaciteKg) &&
            (identical(other.statut, statut) || other.statut == statut) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, compostId, nom, capaciteKg,
      statut, createdAt, updatedAt);

  /// Create a copy of BacCompost
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BacCompostImplCopyWith<_$BacCompostImpl> get copyWith =>
      __$$BacCompostImplCopyWithImpl<_$BacCompostImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BacCompostImplToJson(
      this,
    );
  }
}

abstract class _BacCompost implements BacCompost {
  const factory _BacCompost(
          {required final String id,
          @JsonKey(name: 'compost_id') required final String compostId,
          required final String nom,
          @JsonKey(name: 'capacite_kg') final double? capaciteKg,
          required final String statut,
          @JsonKey(name: 'created_at') required final DateTime createdAt,
          @JsonKey(name: 'updated_at') required final DateTime updatedAt}) =
      _$BacCompostImpl;

  factory _BacCompost.fromJson(Map<String, dynamic> json) =
      _$BacCompostImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'compost_id')
  String get compostId;
  @override
  String get nom;
  @override
  @JsonKey(name: 'capacite_kg')
  double? get capaciteKg;
  @override
  String get statut;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;

  /// Create a copy of BacCompost
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BacCompostImplCopyWith<_$BacCompostImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
