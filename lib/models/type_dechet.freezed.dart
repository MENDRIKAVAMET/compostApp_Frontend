// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'type_dechet.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TypeDechet _$TypeDechetFromJson(Map<String, dynamic> json) {
  return _TypeDechet.fromJson(json);
}

/// @nodoc
mixin _$TypeDechet {
  String get id => throw _privateConstructorUsedError;
  String get nom => throw _privateConstructorUsedError;
  bool get compostable => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this TypeDechet to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TypeDechet
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TypeDechetCopyWith<TypeDechet> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TypeDechetCopyWith<$Res> {
  factory $TypeDechetCopyWith(
          TypeDechet value, $Res Function(TypeDechet) then) =
      _$TypeDechetCopyWithImpl<$Res, TypeDechet>;
  @useResult
  $Res call(
      {String id,
      String nom,
      bool compostable,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class _$TypeDechetCopyWithImpl<$Res, $Val extends TypeDechet>
    implements $TypeDechetCopyWith<$Res> {
  _$TypeDechetCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TypeDechet
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? nom = null,
    Object? compostable = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      nom: null == nom
          ? _value.nom
          : nom // ignore: cast_nullable_to_non_nullable
              as String,
      compostable: null == compostable
          ? _value.compostable
          : compostable // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TypeDechetImplCopyWith<$Res>
    implements $TypeDechetCopyWith<$Res> {
  factory _$$TypeDechetImplCopyWith(
          _$TypeDechetImpl value, $Res Function(_$TypeDechetImpl) then) =
      __$$TypeDechetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String nom,
      bool compostable,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class __$$TypeDechetImplCopyWithImpl<$Res>
    extends _$TypeDechetCopyWithImpl<$Res, _$TypeDechetImpl>
    implements _$$TypeDechetImplCopyWith<$Res> {
  __$$TypeDechetImplCopyWithImpl(
      _$TypeDechetImpl _value, $Res Function(_$TypeDechetImpl) _then)
      : super(_value, _then);

  /// Create a copy of TypeDechet
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? nom = null,
    Object? compostable = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$TypeDechetImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      nom: null == nom
          ? _value.nom
          : nom // ignore: cast_nullable_to_non_nullable
              as String,
      compostable: null == compostable
          ? _value.compostable
          : compostable // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TypeDechetImpl implements _TypeDechet {
  const _$TypeDechetImpl(
      {required this.id,
      required this.nom,
      required this.compostable,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt});

  factory _$TypeDechetImpl.fromJson(Map<String, dynamic> json) =>
      _$$TypeDechetImplFromJson(json);

  @override
  final String id;
  @override
  final String nom;
  @override
  final bool compostable;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'TypeDechet(id: $id, nom: $nom, compostable: $compostable, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TypeDechetImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.nom, nom) || other.nom == nom) &&
            (identical(other.compostable, compostable) ||
                other.compostable == compostable) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, nom, compostable, createdAt, updatedAt);

  /// Create a copy of TypeDechet
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TypeDechetImplCopyWith<_$TypeDechetImpl> get copyWith =>
      __$$TypeDechetImplCopyWithImpl<_$TypeDechetImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TypeDechetImplToJson(
      this,
    );
  }
}

abstract class _TypeDechet implements TypeDechet {
  const factory _TypeDechet(
          {required final String id,
          required final String nom,
          required final bool compostable,
          @JsonKey(name: 'created_at') final DateTime? createdAt,
          @JsonKey(name: 'updated_at') final DateTime? updatedAt}) =
      _$TypeDechetImpl;

  factory _TypeDechet.fromJson(Map<String, dynamic> json) =
      _$TypeDechetImpl.fromJson;

  @override
  String get id;
  @override
  String get nom;
  @override
  bool get compostable;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;

  /// Create a copy of TypeDechet
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TypeDechetImplCopyWith<_$TypeDechetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
