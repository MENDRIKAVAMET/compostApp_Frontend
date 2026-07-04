import 'package:freezed_annotation/freezed_annotation.dart';

part 'dechet.freezed.dart';
part 'dechet.g.dart';

@freezed
class Dechet with _$Dechet {
  const factory Dechet({
    required String id,
    @JsonKey(name: 'compost_id') required String compostId,
    @JsonKey(name: 'type_dechet_id') required String typeDechetId,
    required double quantite,
    required String unite,
    @JsonKey(name: 'date_ajout') required DateTime dateAjout,
    String? commentaire,
    @JsonKey(name: 'utilisateur_id') String? utilisateurId,
    @JsonKey(name: 'sync_status') @Default('synced') String syncStatus,
  }) = _Dechet;

  factory Dechet.fromJson(Map<String, dynamic> json) => _$DechetFromJson(json);
}
