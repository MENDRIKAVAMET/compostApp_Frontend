// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bac_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BacStatsImpl _$$BacStatsImplFromJson(Map<String, dynamic> json) =>
    _$BacStatsImpl(
      tauxRemplissage: (json['taux_remplissage'] as num).toDouble(),
      actionsCount: (json['actions_count'] as num).toInt(),
      derniereAction: json['derniere_action'] == null
          ? null
          : DateTime.parse(json['derniere_action'] as String),
      actionsParSemaine: (json['actions_par_semaine'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$BacStatsImplToJson(_$BacStatsImpl instance) =>
    <String, dynamic>{
      'taux_remplissage': instance.tauxRemplissage,
      'actions_count': instance.actionsCount,
      'derniere_action': instance.derniereAction?.toIso8601String(),
      'actions_par_semaine': instance.actionsParSemaine,
    };
