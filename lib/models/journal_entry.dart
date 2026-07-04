import 'package:freezed_annotation/freezed_annotation.dart';

part 'journal_entry.freezed.dart';
part 'journal_entry.g.dart';

@freezed
class JournalEntry with _$JournalEntry {
  const factory JournalEntry({
    required String id,
    @JsonKey(name: 'compost_id') required String compostId,
    @JsonKey(name: 'type_dechet_id') required String typeDechetId,
    @JsonKey(name: 'type_dechet_nom') String? typeDechetNom,
    required double quantite,
    required String unite,
    @JsonKey(name: 'date_ajout') required DateTime dateAjout,
    String? commentaire,
    @JsonKey(name: 'compost_nom') String? compostNom,
  }) = _JournalEntry;

  factory JournalEntry.fromJson(Map<String, dynamic> json) =>
      _$JournalEntryFromJson(json);
}
