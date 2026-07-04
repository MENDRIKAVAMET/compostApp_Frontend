// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'utilisateur_organisation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UtilisateurOrganisationImpl _$$UtilisateurOrganisationImplFromJson(
        Map<String, dynamic> json) =>
    _$UtilisateurOrganisationImpl(
      utilisateurId: json['utilisateurId'] as String,
      organisationId: json['organisation_id'] as String,
      role: json['role'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$UtilisateurOrganisationImplToJson(
        _$UtilisateurOrganisationImpl instance) =>
    <String, dynamic>{
      'utilisateurId': instance.utilisateurId,
      'organisation_id': instance.organisationId,
      'role': instance.role,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
