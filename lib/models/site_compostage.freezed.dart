// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'site_compostage.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SiteCompostage _$SiteCompostageFromJson(Map<String, dynamic> json) {
  return _SiteCompostage.fromJson(json);
}

/// @nodoc
mixin _$SiteCompostage {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'organisation_id')
  String get organisationId => throw _privateConstructorUsedError;
  String get nom => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this SiteCompostage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SiteCompostage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SiteCompostageCopyWith<SiteCompostage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SiteCompostageCopyWith<$Res> {
  factory $SiteCompostageCopyWith(
          SiteCompostage value, $Res Function(SiteCompostage) then) =
      _$SiteCompostageCopyWithImpl<$Res, SiteCompostage>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'organisation_id') String organisationId,
      String nom,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class _$SiteCompostageCopyWithImpl<$Res, $Val extends SiteCompostage>
    implements $SiteCompostageCopyWith<$Res> {
  _$SiteCompostageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SiteCompostage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? organisationId = null,
    Object? nom = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      organisationId: null == organisationId
          ? _value.organisationId
          : organisationId // ignore: cast_nullable_to_non_nullable
              as String,
      nom: null == nom
          ? _value.nom
          : nom // ignore: cast_nullable_to_non_nullable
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
abstract class _$$SiteCompostageImplCopyWith<$Res>
    implements $SiteCompostageCopyWith<$Res> {
  factory _$$SiteCompostageImplCopyWith(_$SiteCompostageImpl value,
          $Res Function(_$SiteCompostageImpl) then) =
      __$$SiteCompostageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'organisation_id') String organisationId,
      String nom,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class __$$SiteCompostageImplCopyWithImpl<$Res>
    extends _$SiteCompostageCopyWithImpl<$Res, _$SiteCompostageImpl>
    implements _$$SiteCompostageImplCopyWith<$Res> {
  __$$SiteCompostageImplCopyWithImpl(
      _$SiteCompostageImpl _value, $Res Function(_$SiteCompostageImpl) _then)
      : super(_value, _then);

  /// Create a copy of SiteCompostage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? organisationId = null,
    Object? nom = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$SiteCompostageImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      organisationId: null == organisationId
          ? _value.organisationId
          : organisationId // ignore: cast_nullable_to_non_nullable
              as String,
      nom: null == nom
          ? _value.nom
          : nom // ignore: cast_nullable_to_non_nullable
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
class _$SiteCompostageImpl implements _SiteCompostage {
  const _$SiteCompostageImpl(
      {required this.id,
      @JsonKey(name: 'organisation_id') required this.organisationId,
      required this.nom,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt});

  factory _$SiteCompostageImpl.fromJson(Map<String, dynamic> json) =>
      _$$SiteCompostageImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'organisation_id')
  final String organisationId;
  @override
  final String nom;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @override
  String toString() {
    return 'SiteCompostage(id: $id, organisationId: $organisationId, nom: $nom, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SiteCompostageImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.organisationId, organisationId) ||
                other.organisationId == organisationId) &&
            (identical(other.nom, nom) || other.nom == nom) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, organisationId, nom, createdAt, updatedAt);

  /// Create a copy of SiteCompostage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SiteCompostageImplCopyWith<_$SiteCompostageImpl> get copyWith =>
      __$$SiteCompostageImplCopyWithImpl<_$SiteCompostageImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SiteCompostageImplToJson(
      this,
    );
  }
}

abstract class _SiteCompostage implements SiteCompostage {
  const factory _SiteCompostage(
      {required final String id,
      @JsonKey(name: 'organisation_id') required final String organisationId,
      required final String nom,
      @JsonKey(name: 'created_at') required final DateTime createdAt,
      @JsonKey(name: 'updated_at')
      required final DateTime updatedAt}) = _$SiteCompostageImpl;

  factory _SiteCompostage.fromJson(Map<String, dynamic> json) =
      _$SiteCompostageImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'organisation_id')
  String get organisationId;
  @override
  String get nom;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;

  /// Create a copy of SiteCompostage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SiteCompostageImplCopyWith<_$SiteCompostageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
