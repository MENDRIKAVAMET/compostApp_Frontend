// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'site_compostage.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SiteCompostageImpl _$$SiteCompostageImplFromJson(Map<String, dynamic> json) =>
    _$SiteCompostageImpl(
      id: json['id'] as String,
      organisationId: json['organisation_id'] as String,
      nom: json['nom'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$SiteCompostageImplToJson(
        _$SiteCompostageImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'organisation_id': instance.organisationId,
      'nom': instance.nom,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
