// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bac_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BacStats _$BacStatsFromJson(Map<String, dynamic> json) {
  return _BacStats.fromJson(json);
}

/// @nodoc
mixin _$BacStats {
  @JsonKey(name: 'taux_remplissage')
  double get tauxRemplissage => throw _privateConstructorUsedError;
  @JsonKey(name: 'actions_count')
  int get actionsCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'derniere_action')
  DateTime? get derniereAction => throw _privateConstructorUsedError;
  @JsonKey(name: 'actions_par_semaine')
  double? get actionsParSemaine => throw _privateConstructorUsedError;

  /// Serializes this BacStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BacStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BacStatsCopyWith<BacStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BacStatsCopyWith<$Res> {
  factory $BacStatsCopyWith(BacStats value, $Res Function(BacStats) then) =
      _$BacStatsCopyWithImpl<$Res, BacStats>;
  @useResult
  $Res call(
      {@JsonKey(name: 'taux_remplissage') double tauxRemplissage,
      @JsonKey(name: 'actions_count') int actionsCount,
      @JsonKey(name: 'derniere_action') DateTime? derniereAction,
      @JsonKey(name: 'actions_par_semaine') double? actionsParSemaine});
}

/// @nodoc
class _$BacStatsCopyWithImpl<$Res, $Val extends BacStats>
    implements $BacStatsCopyWith<$Res> {
  _$BacStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BacStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tauxRemplissage = null,
    Object? actionsCount = null,
    Object? derniereAction = freezed,
    Object? actionsParSemaine = freezed,
  }) {
    return _then(_value.copyWith(
      tauxRemplissage: null == tauxRemplissage
          ? _value.tauxRemplissage
          : tauxRemplissage // ignore: cast_nullable_to_non_nullable
              as double,
      actionsCount: null == actionsCount
          ? _value.actionsCount
          : actionsCount // ignore: cast_nullable_to_non_nullable
              as int,
      derniereAction: freezed == derniereAction
          ? _value.derniereAction
          : derniereAction // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      actionsParSemaine: freezed == actionsParSemaine
          ? _value.actionsParSemaine
          : actionsParSemaine // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BacStatsImplCopyWith<$Res>
    implements $BacStatsCopyWith<$Res> {
  factory _$$BacStatsImplCopyWith(
          _$BacStatsImpl value, $Res Function(_$BacStatsImpl) then) =
      __$$BacStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'taux_remplissage') double tauxRemplissage,
      @JsonKey(name: 'actions_count') int actionsCount,
      @JsonKey(name: 'derniere_action') DateTime? derniereAction,
      @JsonKey(name: 'actions_par_semaine') double? actionsParSemaine});
}

/// @nodoc
class __$$BacStatsImplCopyWithImpl<$Res>
    extends _$BacStatsCopyWithImpl<$Res, _$BacStatsImpl>
    implements _$$BacStatsImplCopyWith<$Res> {
  __$$BacStatsImplCopyWithImpl(
      _$BacStatsImpl _value, $Res Function(_$BacStatsImpl) _then)
      : super(_value, _then);

  /// Create a copy of BacStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tauxRemplissage = null,
    Object? actionsCount = null,
    Object? derniereAction = freezed,
    Object? actionsParSemaine = freezed,
  }) {
    return _then(_$BacStatsImpl(
      tauxRemplissage: null == tauxRemplissage
          ? _value.tauxRemplissage
          : tauxRemplissage // ignore: cast_nullable_to_non_nullable
              as double,
      actionsCount: null == actionsCount
          ? _value.actionsCount
          : actionsCount // ignore: cast_nullable_to_non_nullable
              as int,
      derniereAction: freezed == derniereAction
          ? _value.derniereAction
          : derniereAction // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      actionsParSemaine: freezed == actionsParSemaine
          ? _value.actionsParSemaine
          : actionsParSemaine // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BacStatsImpl implements _BacStats {
  const _$BacStatsImpl(
      {@JsonKey(name: 'taux_remplissage') required this.tauxRemplissage,
      @JsonKey(name: 'actions_count') required this.actionsCount,
      @JsonKey(name: 'derniere_action') this.derniereAction,
      @JsonKey(name: 'actions_par_semaine') this.actionsParSemaine});

  factory _$BacStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$BacStatsImplFromJson(json);

  @override
  @JsonKey(name: 'taux_remplissage')
  final double tauxRemplissage;
  @override
  @JsonKey(name: 'actions_count')
  final int actionsCount;
  @override
  @JsonKey(name: 'derniere_action')
  final DateTime? derniereAction;
  @override
  @JsonKey(name: 'actions_par_semaine')
  final double? actionsParSemaine;

  @override
  String toString() {
    return 'BacStats(tauxRemplissage: $tauxRemplissage, actionsCount: $actionsCount, derniereAction: $derniereAction, actionsParSemaine: $actionsParSemaine)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BacStatsImpl &&
            (identical(other.tauxRemplissage, tauxRemplissage) ||
                other.tauxRemplissage == tauxRemplissage) &&
            (identical(other.actionsCount, actionsCount) ||
                other.actionsCount == actionsCount) &&
            (identical(other.derniereAction, derniereAction) ||
                other.derniereAction == derniereAction) &&
            (identical(other.actionsParSemaine, actionsParSemaine) ||
                other.actionsParSemaine == actionsParSemaine));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, tauxRemplissage, actionsCount,
      derniereAction, actionsParSemaine);

  /// Create a copy of BacStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BacStatsImplCopyWith<_$BacStatsImpl> get copyWith =>
      __$$BacStatsImplCopyWithImpl<_$BacStatsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BacStatsImplToJson(
      this,
    );
  }
}

abstract class _BacStats implements BacStats {
  const factory _BacStats(
      {@JsonKey(name: 'taux_remplissage') required final double tauxRemplissage,
      @JsonKey(name: 'actions_count') required final int actionsCount,
      @JsonKey(name: 'derniere_action') final DateTime? derniereAction,
      @JsonKey(name: 'actions_par_semaine')
      final double? actionsParSemaine}) = _$BacStatsImpl;

  factory _BacStats.fromJson(Map<String, dynamic> json) =
      _$BacStatsImpl.fromJson;

  @override
  @JsonKey(name: 'taux_remplissage')
  double get tauxRemplissage;
  @override
  @JsonKey(name: 'actions_count')
  int get actionsCount;
  @override
  @JsonKey(name: 'derniere_action')
  DateTime? get derniereAction;
  @override
  @JsonKey(name: 'actions_par_semaine')
  double? get actionsParSemaine;

  /// Create a copy of BacStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BacStatsImplCopyWith<_$BacStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
