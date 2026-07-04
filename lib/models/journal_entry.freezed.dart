// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'journal_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

JournalEntry _$JournalEntryFromJson(Map<String, dynamic> json) {
  return _JournalEntry.fromJson(json);
}

/// @nodoc
mixin _$JournalEntry {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'compost_id')
  String get compostId => throw _privateConstructorUsedError;
  @JsonKey(name: 'type_dechet_id')
  String get typeDechetId => throw _privateConstructorUsedError;
  @JsonKey(name: 'type_dechet_nom')
  String? get typeDechetNom => throw _privateConstructorUsedError;
  double get quantite => throw _privateConstructorUsedError;
  String get unite => throw _privateConstructorUsedError;
  @JsonKey(name: 'date_ajout')
  DateTime get dateAjout => throw _privateConstructorUsedError;
  String? get commentaire => throw _privateConstructorUsedError;
  @JsonKey(name: 'compost_nom')
  String? get compostNom => throw _privateConstructorUsedError;

  /// Serializes this JournalEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of JournalEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JournalEntryCopyWith<JournalEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JournalEntryCopyWith<$Res> {
  factory $JournalEntryCopyWith(
          JournalEntry value, $Res Function(JournalEntry) then) =
      _$JournalEntryCopyWithImpl<$Res, JournalEntry>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'compost_id') String compostId,
      @JsonKey(name: 'type_dechet_id') String typeDechetId,
      @JsonKey(name: 'type_dechet_nom') String? typeDechetNom,
      double quantite,
      String unite,
      @JsonKey(name: 'date_ajout') DateTime dateAjout,
      String? commentaire,
      @JsonKey(name: 'compost_nom') String? compostNom});
}

/// @nodoc
class _$JournalEntryCopyWithImpl<$Res, $Val extends JournalEntry>
    implements $JournalEntryCopyWith<$Res> {
  _$JournalEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of JournalEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? compostId = null,
    Object? typeDechetId = null,
    Object? typeDechetNom = freezed,
    Object? quantite = null,
    Object? unite = null,
    Object? dateAjout = null,
    Object? commentaire = freezed,
    Object? compostNom = freezed,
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
      typeDechetId: null == typeDechetId
          ? _value.typeDechetId
          : typeDechetId // ignore: cast_nullable_to_non_nullable
              as String,
      typeDechetNom: freezed == typeDechetNom
          ? _value.typeDechetNom
          : typeDechetNom // ignore: cast_nullable_to_non_nullable
              as String?,
      quantite: null == quantite
          ? _value.quantite
          : quantite // ignore: cast_nullable_to_non_nullable
              as double,
      unite: null == unite
          ? _value.unite
          : unite // ignore: cast_nullable_to_non_nullable
              as String,
      dateAjout: null == dateAjout
          ? _value.dateAjout
          : dateAjout // ignore: cast_nullable_to_non_nullable
              as DateTime,
      commentaire: freezed == commentaire
          ? _value.commentaire
          : commentaire // ignore: cast_nullable_to_non_nullable
              as String?,
      compostNom: freezed == compostNom
          ? _value.compostNom
          : compostNom // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$JournalEntryImplCopyWith<$Res>
    implements $JournalEntryCopyWith<$Res> {
  factory _$$JournalEntryImplCopyWith(
          _$JournalEntryImpl value, $Res Function(_$JournalEntryImpl) then) =
      __$$JournalEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'compost_id') String compostId,
      @JsonKey(name: 'type_dechet_id') String typeDechetId,
      @JsonKey(name: 'type_dechet_nom') String? typeDechetNom,
      double quantite,
      String unite,
      @JsonKey(name: 'date_ajout') DateTime dateAjout,
      String? commentaire,
      @JsonKey(name: 'compost_nom') String? compostNom});
}

/// @nodoc
class __$$JournalEntryImplCopyWithImpl<$Res>
    extends _$JournalEntryCopyWithImpl<$Res, _$JournalEntryImpl>
    implements _$$JournalEntryImplCopyWith<$Res> {
  __$$JournalEntryImplCopyWithImpl(
      _$JournalEntryImpl _value, $Res Function(_$JournalEntryImpl) _then)
      : super(_value, _then);

  /// Create a copy of JournalEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? compostId = null,
    Object? typeDechetId = null,
    Object? typeDechetNom = freezed,
    Object? quantite = null,
    Object? unite = null,
    Object? dateAjout = null,
    Object? commentaire = freezed,
    Object? compostNom = freezed,
  }) {
    return _then(_$JournalEntryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      compostId: null == compostId
          ? _value.compostId
          : compostId // ignore: cast_nullable_to_non_nullable
              as String,
      typeDechetId: null == typeDechetId
          ? _value.typeDechetId
          : typeDechetId // ignore: cast_nullable_to_non_nullable
              as String,
      typeDechetNom: freezed == typeDechetNom
          ? _value.typeDechetNom
          : typeDechetNom // ignore: cast_nullable_to_non_nullable
              as String?,
      quantite: null == quantite
          ? _value.quantite
          : quantite // ignore: cast_nullable_to_non_nullable
              as double,
      unite: null == unite
          ? _value.unite
          : unite // ignore: cast_nullable_to_non_nullable
              as String,
      dateAjout: null == dateAjout
          ? _value.dateAjout
          : dateAjout // ignore: cast_nullable_to_non_nullable
              as DateTime,
      commentaire: freezed == commentaire
          ? _value.commentaire
          : commentaire // ignore: cast_nullable_to_non_nullable
              as String?,
      compostNom: freezed == compostNom
          ? _value.compostNom
          : compostNom // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$JournalEntryImpl implements _JournalEntry {
  const _$JournalEntryImpl(
      {required this.id,
      @JsonKey(name: 'compost_id') required this.compostId,
      @JsonKey(name: 'type_dechet_id') required this.typeDechetId,
      @JsonKey(name: 'type_dechet_nom') this.typeDechetNom,
      required this.quantite,
      required this.unite,
      @JsonKey(name: 'date_ajout') required this.dateAjout,
      this.commentaire,
      @JsonKey(name: 'compost_nom') this.compostNom});

  factory _$JournalEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$JournalEntryImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'compost_id')
  final String compostId;
  @override
  @JsonKey(name: 'type_dechet_id')
  final String typeDechetId;
  @override
  @JsonKey(name: 'type_dechet_nom')
  final String? typeDechetNom;
  @override
  final double quantite;
  @override
  final String unite;
  @override
  @JsonKey(name: 'date_ajout')
  final DateTime dateAjout;
  @override
  final String? commentaire;
  @override
  @JsonKey(name: 'compost_nom')
  final String? compostNom;

  @override
  String toString() {
    return 'JournalEntry(id: $id, compostId: $compostId, typeDechetId: $typeDechetId, typeDechetNom: $typeDechetNom, quantite: $quantite, unite: $unite, dateAjout: $dateAjout, commentaire: $commentaire, compostNom: $compostNom)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JournalEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.compostId, compostId) ||
                other.compostId == compostId) &&
            (identical(other.typeDechetId, typeDechetId) ||
                other.typeDechetId == typeDechetId) &&
            (identical(other.typeDechetNom, typeDechetNom) ||
                other.typeDechetNom == typeDechetNom) &&
            (identical(other.quantite, quantite) ||
                other.quantite == quantite) &&
            (identical(other.unite, unite) || other.unite == unite) &&
            (identical(other.dateAjout, dateAjout) ||
                other.dateAjout == dateAjout) &&
            (identical(other.commentaire, commentaire) ||
                other.commentaire == commentaire) &&
            (identical(other.compostNom, compostNom) ||
                other.compostNom == compostNom));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, compostId, typeDechetId,
      typeDechetNom, quantite, unite, dateAjout, commentaire, compostNom);

  /// Create a copy of JournalEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JournalEntryImplCopyWith<_$JournalEntryImpl> get copyWith =>
      __$$JournalEntryImplCopyWithImpl<_$JournalEntryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$JournalEntryImplToJson(
      this,
    );
  }
}

abstract class _JournalEntry implements JournalEntry {
  const factory _JournalEntry(
          {required final String id,
          @JsonKey(name: 'compost_id') required final String compostId,
          @JsonKey(name: 'type_dechet_id') required final String typeDechetId,
          @JsonKey(name: 'type_dechet_nom') final String? typeDechetNom,
          required final double quantite,
          required final String unite,
          @JsonKey(name: 'date_ajout') required final DateTime dateAjout,
          final String? commentaire,
          @JsonKey(name: 'compost_nom') final String? compostNom}) =
      _$JournalEntryImpl;

  factory _JournalEntry.fromJson(Map<String, dynamic> json) =
      _$JournalEntryImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'compost_id')
  String get compostId;
  @override
  @JsonKey(name: 'type_dechet_id')
  String get typeDechetId;
  @override
  @JsonKey(name: 'type_dechet_nom')
  String? get typeDechetNom;
  @override
  double get quantite;
  @override
  String get unite;
  @override
  @JsonKey(name: 'date_ajout')
  DateTime get dateAjout;
  @override
  String? get commentaire;
  @override
  @JsonKey(name: 'compost_nom')
  String? get compostNom;

  /// Create a copy of JournalEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JournalEntryImplCopyWith<_$JournalEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
