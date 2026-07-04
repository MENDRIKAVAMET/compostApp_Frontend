// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bac_compost.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BacCompostImpl _$$BacCompostImplFromJson(Map<String, dynamic> json) =>
    _$BacCompostImpl(
      id: json['id'] as String,
      compostId: json['compost_id'] as String,
      nom: json['nom'] as String,
      capaciteKg: (json['capacite_kg'] as num?)?.toDouble(),
      statut: json['statut'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$BacCompostImplToJson(_$BacCompostImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'compost_id': instance.compostId,
      'nom': instance.nom,
      'capacite_kg': instance.capaciteKg,
      'statut': instance.statut,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
