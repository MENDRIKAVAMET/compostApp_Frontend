// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'utilisateur_organisation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UtilisateurOrganisation _$UtilisateurOrganisationFromJson(
    Map<String, dynamic> json) {
  return _UtilisateurOrganisation.fromJson(json);
}

/// @nodoc
mixin _$UtilisateurOrganisation {
  String get utilisateurId => throw _privateConstructorUsedError;
  @JsonKey(name: 'organisation_id')
  String get organisationId => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this UtilisateurOrganisation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UtilisateurOrganisation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UtilisateurOrganisationCopyWith<UtilisateurOrganisation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UtilisateurOrganisationCopyWith<$Res> {
  factory $UtilisateurOrganisationCopyWith(UtilisateurOrganisation value,
          $Res Function(UtilisateurOrganisation) then) =
      _$UtilisateurOrganisationCopyWithImpl<$Res, UtilisateurOrganisation>;
  @useResult
  $Res call(
      {String utilisateurId,
      @JsonKey(name: 'organisation_id') String organisationId,
      String role,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class _$UtilisateurOrganisationCopyWithImpl<$Res,
        $Val extends UtilisateurOrganisation>
    implements $UtilisateurOrganisationCopyWith<$Res> {
  _$UtilisateurOrganisationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UtilisateurOrganisation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? utilisateurId = null,
    Object? organisationId = null,
    Object? role = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      utilisateurId: null == utilisateurId
          ? _value.utilisateurId
          : utilisateurId // ignore: cast_nullable_to_non_nullable
              as String,
      organisationId: null == organisationId
          ? _value.organisationId
          : organisationId // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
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
abstract class _$$UtilisateurOrganisationImplCopyWith<$Res>
    implements $UtilisateurOrganisationCopyWith<$Res> {
  factory _$$UtilisateurOrganisationImplCopyWith(
          _$UtilisateurOrganisationImpl value,
          $Res Function(_$UtilisateurOrganisationImpl) then) =
      __$$UtilisateurOrganisationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String utilisateurId,
      @JsonKey(name: 'organisation_id') String organisationId,
      String role,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt});
}

/// @nodoc
class __$$UtilisateurOrganisationImplCopyWithImpl<$Res>
    extends _$UtilisateurOrganisationCopyWithImpl<$Res,
        _$UtilisateurOrganisationImpl>
    implements _$$UtilisateurOrganisationImplCopyWith<$Res> {
  __$$UtilisateurOrganisationImplCopyWithImpl(
      _$UtilisateurOrganisationImpl _value,
      $Res Function(_$UtilisateurOrganisationImpl) _then)
      : super(_value, _then);

  /// Create a copy of UtilisateurOrganisation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? utilisateurId = null,
    Object? organisationId = null,
    Object? role = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$UtilisateurOrganisationImpl(
      utilisateurId: null == utilisateurId
          ? _value.utilisateurId
          : utilisateurId // ignore: cast_nullable_to_non_nullable
              as String,
      organisationId: null == organisationId
          ? _value.organisationId
          : organisationId // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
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
class _$UtilisateurOrganisationImpl implements _UtilisateurOrganisation {
  const _$UtilisateurOrganisationImpl(
      {required this.utilisateurId,
      @JsonKey(name: 'organisation_id') required this.organisationId,
      required this.role,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt});

  factory _$UtilisateurOrganisationImpl.fromJson(Map<String, dynamic> json) =>
      _$$UtilisateurOrganisationImplFromJson(json);

  @override
  final String utilisateurId;
  @override
  @JsonKey(name: 'organisation_id')
  final String organisationId;
  @override
  final String role;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @override
  String toString() {
    return 'UtilisateurOrganisation(utilisateurId: $utilisateurId, organisationId: $organisationId, role: $role, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UtilisateurOrganisationImpl &&
            (identical(other.utilisateurId, utilisateurId) ||
                other.utilisateurId == utilisateurId) &&
            (identical(other.organisationId, organisationId) ||
                other.organisationId == organisationId) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, utilisateurId, organisationId, role, createdAt, updatedAt);

  /// Create a copy of UtilisateurOrganisation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UtilisateurOrganisationImplCopyWith<_$UtilisateurOrganisationImpl>
      get copyWith => __$$UtilisateurOrganisationImplCopyWithImpl<
          _$UtilisateurOrganisationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UtilisateurOrganisationImplToJson(
      this,
    );
  }
}

abstract class _UtilisateurOrganisation implements UtilisateurOrganisation {
  const factory _UtilisateurOrganisation(
      {required final String utilisateurId,
      @JsonKey(name: 'organisation_id') required final String organisationId,
      required final String role,
      @JsonKey(name: 'created_at') required final DateTime createdAt,
      @JsonKey(name: 'updated_at')
      required final DateTime updatedAt}) = _$UtilisateurOrganisationImpl;

  factory _UtilisateurOrganisation.fromJson(Map<String, dynamic> json) =
      _$UtilisateurOrganisationImpl.fromJson;

  @override
  String get utilisateurId;
  @override
  @JsonKey(name: 'organisation_id')
  String get organisationId;
  @override
  String get role;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;

  /// Create a copy of UtilisateurOrganisation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UtilisateurOrganisationImplCopyWith<_$UtilisateurOrganisationImpl>
      get copyWith => throw _privateConstructorUsedError;
}
