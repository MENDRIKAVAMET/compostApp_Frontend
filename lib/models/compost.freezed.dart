// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'compost.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Compost _$CompostFromJson(Map<String, dynamic> json) {
  return _Compost.fromJson(json);
}

/// @nodoc
mixin _$Compost {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'site_id')
  String get siteId => throw _privateConstructorUsedError;
  String get nom => throw _privateConstructorUsedError;
  String get statut => throw _privateConstructorUsedError;
  @JsonKey(name: 'date_demarrage')
  DateTime? get dateDemarrage => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Compost to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Compost
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CompostCopyWith<Compost> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompostCopyWith<$Res> {
  factory $CompostCopyWith(Compost value, $Res Function(Compost) then) =
      _$CompostCopyWithImpl<$Res, Compost>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'site_id') String siteId,
      String nom,
      String statut,
      @JsonKey(name: 'date_demarrage') DateTime? dateDemarrage,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class _$CompostCopyWithImpl<$Res, $Val extends Compost>
    implements $CompostCopyWith<$Res> {
  _$CompostCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Compost
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? siteId = null,
    Object? nom = null,
    Object? statut = null,
    Object? dateDemarrage = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      siteId: null == siteId
          ? _value.siteId
          : siteId // ignore: cast_nullable_to_non_nullable
              as String,
      nom: null == nom
          ? _value.nom
          : nom // ignore: cast_nullable_to_non_nullable
              as String,
      statut: null == statut
          ? _value.statut
          : statut // ignore: cast_nullable_to_non_nullable
              as String,
      dateDemarrage: freezed == dateDemarrage
          ? _value.dateDemarrage
          : dateDemarrage // ignore: cast_nullable_to_non_nullable
              as DateTime?,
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
abstract class _$$CompostImplCopyWith<$Res> implements $CompostCopyWith<$Res> {
  factory _$$CompostImplCopyWith(
          _$CompostImpl value, $Res Function(_$CompostImpl) then) =
      __$$CompostImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'site_id') String siteId,
      String nom,
      String statut,
      @JsonKey(name: 'date_demarrage') DateTime? dateDemarrage,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class __$$CompostImplCopyWithImpl<$Res>
    extends _$CompostCopyWithImpl<$Res, _$CompostImpl>
    implements _$$CompostImplCopyWith<$Res> {
  __$$CompostImplCopyWithImpl(
      _$CompostImpl _value, $Res Function(_$CompostImpl) _then)
      : super(_value, _then);

  /// Create a copy of Compost
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? siteId = null,
    Object? nom = null,
    Object? statut = null,
    Object? dateDemarrage = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$CompostImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      siteId: null == siteId
          ? _value.siteId
          : siteId // ignore: cast_nullable_to_non_nullable
              as String,
      nom: null == nom
          ? _value.nom
          : nom // ignore: cast_nullable_to_non_nullable
              as String,
      statut: null == statut
          ? _value.statut
          : statut // ignore: cast_nullable_to_non_nullable
              as String,
      dateDemarrage: freezed == dateDemarrage
          ? _value.dateDemarrage
          : dateDemarrage // ignore: cast_nullable_to_non_nullable
              as DateTime?,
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
class _$CompostImpl implements _Compost {
  const _$CompostImpl(
      {required this.id,
      @JsonKey(name: 'site_id') required this.siteId,
      required this.nom,
      required this.statut,
      @JsonKey(name: 'date_demarrage') this.dateDemarrage,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt});

  factory _$CompostImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompostImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'site_id')
  final String siteId;
  @override
  final String nom;
  @override
  final String statut;
  @override
  @JsonKey(name: 'date_demarrage')
  final DateTime? dateDemarrage;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @override
  String toString() {
    return 'Compost(id: $id, siteId: $siteId, nom: $nom, statut: $statut, dateDemarrage: $dateDemarrage, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompostImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.siteId, siteId) || other.siteId == siteId) &&
            (identical(other.nom, nom) || other.nom == nom) &&
            (identical(other.statut, statut) || other.statut == statut) &&
            (identical(other.dateDemarrage, dateDemarrage) ||
                other.dateDemarrage == dateDemarrage) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, siteId, nom, statut,
      dateDemarrage, createdAt, updatedAt);

  /// Create a copy of Compost
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CompostImplCopyWith<_$CompostImpl> get copyWith =>
      __$$CompostImplCopyWithImpl<_$CompostImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CompostImplToJson(
      this,
    );
  }
}

abstract class _Compost implements Compost {
  const factory _Compost(
          {required final String id,
          @JsonKey(name: 'site_id') required final String siteId,
          required final String nom,
          required final String statut,
          @JsonKey(name: 'date_demarrage') final DateTime? dateDemarrage,
          @JsonKey(name: 'created_at') required final DateTime createdAt,
          @JsonKey(name: 'updated_at') required final DateTime updatedAt}) =
      _$CompostImpl;

  factory _Compost.fromJson(Map<String, dynamic> json) = _$CompostImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'site_id')
  String get siteId;
  @override
  String get nom;
  @override
  String get statut;
  @override
  @JsonKey(name: 'date_demarrage')
  DateTime? get dateDemarrage;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;

  /// Create a copy of Compost
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CompostImplCopyWith<_$CompostImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
