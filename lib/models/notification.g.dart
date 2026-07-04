// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotificationImpl _$$NotificationImplFromJson(Map<String, dynamic> json) =>
    _$NotificationImpl(
      id: json['id'] as String,
      utilisateurId: json['utilisateur_id'] as String,
      titre: json['titre'] as String,
      message: json['message'] as String,
      typeId: json['type_id'] as String?,
      lu: json['lu'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$NotificationImplToJson(_$NotificationImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'utilisateur_id': instance.utilisateurId,
      'titre': instance.titre,
      'message': instance.message,
      'type_id': instance.typeId,
      'lu': instance.lu,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
