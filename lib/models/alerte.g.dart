// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alerte.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AlerteImpl _$$AlerteImplFromJson(Map<String, dynamic> json) => _$AlerteImpl(
      compostId: json['compost_id'] as String?,
      bacId: json['bac_id'] as String?,
      compostNom: json['compost_nom'] as String?,
      bacNom: json['bac_nom'] as String?,
      siteNom: json['site_nom'] as String?,
      valeur: (json['valeur'] as num?)?.toDouble(),
      dateMesure: json['date_mesure'] == null
          ? null
          : DateTime.parse(json['date_mesure'] as String),
      typeAlerte: json['type_alerte'] as String,
      severite: json['severite'] as String,
      message: json['message'] as String,
    );

Map<String, dynamic> _$$AlerteImplToJson(_$AlerteImpl instance) =>
    <String, dynamic>{
      'compost_id': instance.compostId,
      'bac_id': instance.bacId,
      'compost_nom': instance.compostNom,
      'bac_nom': instance.bacNom,
      'site_nom': instance.siteNom,
      'valeur': instance.valeur,
      'date_mesure': instance.dateMesure?.toIso8601String(),
      'type_alerte': instance.typeAlerte,
      'severite': instance.severite,
      'message': instance.message,
    };
