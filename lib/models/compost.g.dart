// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compost.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CompostImpl _$$CompostImplFromJson(Map<String, dynamic> json) =>
    _$CompostImpl(
      id: json['id'] as String,
      siteId: json['site_id'] as String,
      nom: json['nom'] as String,
      statut: json['statut'] as String,
      dateDemarrage: json['date_demarrage'] == null
          ? null
          : DateTime.parse(json['date_demarrage'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$CompostImplToJson(_$CompostImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'site_id': instance.siteId,
      'nom': instance.nom,
      'statut': instance.statut,
      'date_demarrage': instance.dateDemarrage?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
