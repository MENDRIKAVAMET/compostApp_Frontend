// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alerte.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Alerte _$AlerteFromJson(Map<String, dynamic> json) {
  return _Alerte.fromJson(json);
}

/// @nodoc
mixin _$Alerte {
  @JsonKey(name: 'compost_id')
  String? get compostId => throw _privateConstructorUsedError;
  @JsonKey(name: 'bac_id')
  String? get bacId => throw _privateConstructorUsedError;
  @JsonKey(name: 'compost_nom')
  String? get compostNom => throw _privateConstructorUsedError;
  @JsonKey(name: 'bac_nom')
  String? get bacNom => throw _privateConstructorUsedError;
  @JsonKey(name: 'site_nom')
  String? get siteNom => throw _privateConstructorUsedError;
  double? get valeur => throw _privateConstructorUsedError;
  @JsonKey(name: 'date_mesure')
  DateTime? get dateMesure => throw _privateConstructorUsedError;
  @JsonKey(name: 'type_alerte')
  String get typeAlerte => throw _privateConstructorUsedError;
  String get severite => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this Alerte to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Alerte
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AlerteCopyWith<Alerte> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AlerteCopyWith<$Res> {
  factory $AlerteCopyWith(Alerte value, $Res Function(Alerte) then) =
      _$AlerteCopyWithImpl<$Res, Alerte>;
  @useResult
  $Res call(
      {@JsonKey(name: 'compost_id') String? compostId,
      @JsonKey(name: 'bac_id') String? bacId,
      @JsonKey(name: 'compost_nom') String? compostNom,
      @JsonKey(name: 'bac_nom') String? bacNom,
      @JsonKey(name: 'site_nom') String? siteNom,
      double? valeur,
      @JsonKey(name: 'date_mesure') DateTime? dateMesure,
      @JsonKey(name: 'type_alerte') String typeAlerte,
      String severite,
      String message});
}

/// @nodoc
class _$AlerteCopyWithImpl<$Res, $Val extends Alerte>
    implements $AlerteCopyWith<$Res> {
  _$AlerteCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Alerte
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? compostId = freezed,
    Object? bacId = freezed,
    Object? compostNom = freezed,
    Object? bacNom = freezed,
    Object? siteNom = freezed,
    Object? valeur = freezed,
    Object? dateMesure = freezed,
    Object? typeAlerte = null,
    Object? severite = null,
    Object? message = null,
  }) {
    return _then(_value.copyWith(
      compostId: freezed == compostId
          ? _value.compostId
          : compostId // ignore: cast_nullable_to_non_nullable
              as String?,
      bacId: freezed == bacId
          ? _value.bacId
          : bacId // ignore: cast_nullable_to_non_nullable
              as String?,
      compostNom: freezed == compostNom
          ? _value.compostNom
          : compostNom // ignore: cast_nullable_to_non_nullable
              as String?,
      bacNom: freezed == bacNom
          ? _value.bacNom
          : bacNom // ignore: cast_nullable_to_non_nullable
              as String?,
      siteNom: freezed == siteNom
          ? _value.siteNom
          : siteNom // ignore: cast_nullable_to_non_nullable
              as String?,
      valeur: freezed == valeur
          ? _value.valeur
          : valeur // ignore: cast_nullable_to_non_nullable
              as double?,
      dateMesure: freezed == dateMesure
          ? _value.dateMesure
          : dateMesure // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      typeAlerte: null == typeAlerte
          ? _value.typeAlerte
          : typeAlerte // ignore: cast_nullable_to_non_nullable
              as String,
      severite: null == severite
          ? _value.severite
          : severite // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AlerteImplCopyWith<$Res> implements $AlerteCopyWith<$Res> {
  factory _$$AlerteImplCopyWith(
          _$AlerteImpl value, $Res Function(_$AlerteImpl) then) =
      __$$AlerteImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'compost_id') String? compostId,
      @JsonKey(name: 'bac_id') String? bacId,
      @JsonKey(name: 'compost_nom') String? compostNom,
      @JsonKey(name: 'bac_nom') String? bacNom,
      @JsonKey(name: 'site_nom') String? siteNom,
      double? valeur,
      @JsonKey(name: 'date_mesure') DateTime? dateMesure,
      @JsonKey(name: 'type_alerte') String typeAlerte,
      String severite,
      String message});
}

/// @nodoc
class __$$AlerteImplCopyWithImpl<$Res>
    extends _$AlerteCopyWithImpl<$Res, _$AlerteImpl>
    implements _$$AlerteImplCopyWith<$Res> {
  __$$AlerteImplCopyWithImpl(
      _$AlerteImpl _value, $Res Function(_$AlerteImpl) _then)
      : super(_value, _then);

  /// Create a copy of Alerte
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? compostId = freezed,
    Object? bacId = freezed,
    Object? compostNom = freezed,
    Object? bacNom = freezed,
    Object? siteNom = freezed,
    Object? valeur = freezed,
    Object? dateMesure = freezed,
    Object? typeAlerte = null,
    Object? severite = null,
    Object? message = null,
  }) {
    return _then(_$AlerteImpl(
      compostId: freezed == compostId
          ? _value.compostId
          : compostId // ignore: cast_nullable_to_non_nullable
              as String?,
      bacId: freezed == bacId
          ? _value.bacId
          : bacId // ignore: cast_nullable_to_non_nullable
              as String?,
      compostNom: freezed == compostNom
          ? _value.compostNom
          : compostNom // ignore: cast_nullable_to_non_nullable
              as String?,
      bacNom: freezed == bacNom
          ? _value.bacNom
          : bacNom // ignore: cast_nullable_to_non_nullable
              as String?,
      siteNom: freezed == siteNom
          ? _value.siteNom
          : siteNom // ignore: cast_nullable_to_non_nullable
              as String?,
      valeur: freezed == valeur
          ? _value.valeur
          : valeur // ignore: cast_nullable_to_non_nullable
              as double?,
      dateMesure: freezed == dateMesure
          ? _value.dateMesure
          : dateMesure // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      typeAlerte: null == typeAlerte
          ? _value.typeAlerte
          : typeAlerte // ignore: cast_nullable_to_non_nullable
              as String,
      severite: null == severite
          ? _value.severite
          : severite // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AlerteImpl implements _Alerte {
  const _$AlerteImpl(
      {@JsonKey(name: 'compost_id') this.compostId,
      @JsonKey(name: 'bac_id') this.bacId,
      @JsonKey(name: 'compost_nom') this.compostNom,
      @JsonKey(name: 'bac_nom') this.bacNom,
      @JsonKey(name: 'site_nom') this.siteNom,
      this.valeur,
      @JsonKey(name: 'date_mesure') this.dateMesure,
      @JsonKey(name: 'type_alerte') required this.typeAlerte,
      required this.severite,
      required this.message});

  factory _$AlerteImpl.fromJson(Map<String, dynamic> json) =>
      _$$AlerteImplFromJson(json);

  @override
  @JsonKey(name: 'compost_id')
  final String? compostId;
  @override
  @JsonKey(name: 'bac_id')
  final String? bacId;
  @override
  @JsonKey(name: 'compost_nom')
  final String? compostNom;
  @override
  @JsonKey(name: 'bac_nom')
  final String? bacNom;
  @override
  @JsonKey(name: 'site_nom')
  final String? siteNom;
  @override
  final double? valeur;
  @override
  @JsonKey(name: 'date_mesure')
  final DateTime? dateMesure;
  @override
  @JsonKey(name: 'type_alerte')
  final String typeAlerte;
  @override
  final String severite;
  @override
  final String message;

  @override
  String toString() {
    return 'Alerte(compostId: $compostId, bacId: $bacId, compostNom: $compostNom, bacNom: $bacNom, siteNom: $siteNom, valeur: $valeur, dateMesure: $dateMesure, typeAlerte: $typeAlerte, severite: $severite, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AlerteImpl &&
            (identical(other.compostId, compostId) ||
                other.compostId == compostId) &&
            (identical(other.bacId, bacId) || other.bacId == bacId) &&
            (identical(other.compostNom, compostNom) ||
                other.compostNom == compostNom) &&
            (identical(other.bacNom, bacNom) || other.bacNom == bacNom) &&
            (identical(other.siteNom, siteNom) || other.siteNom == siteNom) &&
            (identical(other.valeur, valeur) || other.valeur == valeur) &&
            (identical(other.dateMesure, dateMesure) ||
                other.dateMesure == dateMesure) &&
            (identical(other.typeAlerte, typeAlerte) ||
                other.typeAlerte == typeAlerte) &&
            (identical(other.severite, severite) ||
                other.severite == severite) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, compostId, bacId, compostNom,
      bacNom, siteNom, valeur, dateMesure, typeAlerte, severite, message);

  /// Create a copy of Alerte
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AlerteImplCopyWith<_$AlerteImpl> get copyWith =>
      __$$AlerteImplCopyWithImpl<_$AlerteImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AlerteImplToJson(
      this,
    );
  }
}

abstract class _Alerte implements Alerte {
  const factory _Alerte(
      {@JsonKey(name: 'compost_id') final String? compostId,
      @JsonKey(name: 'bac_id') final String? bacId,
      @JsonKey(name: 'compost_nom') final String? compostNom,
      @JsonKey(name: 'bac_nom') final String? bacNom,
      @JsonKey(name: 'site_nom') final String? siteNom,
      final double? valeur,
      @JsonKey(name: 'date_mesure') final DateTime? dateMesure,
      @JsonKey(name: 'type_alerte') required final String typeAlerte,
      required final String severite,
      required final String message}) = _$AlerteImpl;

  factory _Alerte.fromJson(Map<String, dynamic> json) = _$AlerteImpl.fromJson;

  @override
  @JsonKey(name: 'compost_id')
  String? get compostId;
  @override
  @JsonKey(name: 'bac_id')
  String? get bacId;
  @override
  @JsonKey(name: 'compost_nom')
  String? get compostNom;
  @override
  @JsonKey(name: 'bac_nom')
  String? get bacNom;
  @override
  @JsonKey(name: 'site_nom')
  String? get siteNom;
  @override
  double? get valeur;
  @override
  @JsonKey(name: 'date_mesure')
  DateTime? get dateMesure;
  @override
  @JsonKey(name: 'type_alerte')
  String get typeAlerte;
  @override
  String get severite;
  @override
  String get message;

  /// Create a copy of Alerte
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AlerteImplCopyWith<_$AlerteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
