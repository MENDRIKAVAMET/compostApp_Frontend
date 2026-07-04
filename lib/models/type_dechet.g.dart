// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'type_dechet.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TypeDechetImpl _$$TypeDechetImplFromJson(Map<String, dynamic> json) =>
    _$TypeDechetImpl(
      id: json['id'] as String,
      nom: json['nom'] as String,
      compostable: json['compostable'] as bool,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$TypeDechetImplToJson(_$TypeDechetImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nom': instance.nom,
      'compostable': instance.compostable,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
