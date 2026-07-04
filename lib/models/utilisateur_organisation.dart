import 'package:freezed_annotation/freezed_annotation.dart';

part 'utilisateur_organisation.freezed.dart';
part 'utilisateur_organisation.g.dart';

@freezed
class UtilisateurOrganisation with _$UtilisateurOrganisation {
  const factory UtilisateurOrganisation({
    required String utilisateurId,
    @JsonKey(name: 'organisation_id') required String organisationId,
    required String role,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _UtilisateurOrganisation;

  factory UtilisateurOrganisation.fromJson(Map<String, dynamic> json) =>
      _$UtilisateurOrganisationFromJson(json);
}
