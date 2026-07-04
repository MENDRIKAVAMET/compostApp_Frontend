// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dechet.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DechetImpl _$$DechetImplFromJson(Map<String, dynamic> json) => _$DechetImpl(
      id: json['id'] as String,
      compostId: json['compost_id'] as String,
      typeDechetId: json['type_dechet_id'] as String,
      quantite: (json['quantite'] as num).toDouble(),
      unite: json['unite'] as String,
      dateAjout: DateTime.parse(json['date_ajout'] as String),
      commentaire: json['commentaire'] as String?,
      utilisateurId: json['utilisateur_id'] as String?,
      syncStatus: json['sync_status'] as String? ?? 'synced',
    );

Map<String, dynamic> _$$DechetImplToJson(_$DechetImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'compost_id': instance.compostId,
      'type_dechet_id': instance.typeDechetId,
      'quantite': instance.quantite,
      'unite': instance.unite,
      'date_ajout': instance.dateAjout.toIso8601String(),
      'commentaire': instance.commentaire,
      'utilisateur_id': instance.utilisateurId,
      'sync_status': instance.syncStatus,
    };
