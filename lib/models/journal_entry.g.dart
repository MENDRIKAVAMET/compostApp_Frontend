// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journal_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$JournalEntryImpl _$$JournalEntryImplFromJson(Map<String, dynamic> json) =>
    _$JournalEntryImpl(
      id: json['id'] as String,
      compostId: json['compost_id'] as String,
      typeDechetId: json['type_dechet_id'] as String,
      typeDechetNom: json['type_dechet_nom'] as String?,
      quantite: (json['quantite'] as num).toDouble(),
      unite: json['unite'] as String,
      dateAjout: DateTime.parse(json['date_ajout'] as String),
      commentaire: json['commentaire'] as String?,
      compostNom: json['compost_nom'] as String?,
    );

Map<String, dynamic> _$$JournalEntryImplToJson(_$JournalEntryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'compost_id': instance.compostId,
      'type_dechet_id': instance.typeDechetId,
      'type_dechet_nom': instance.typeDechetNom,
      'quantite': instance.quantite,
      'unite': instance.unite,
      'date_ajout': instance.dateAjout.toIso8601String(),
      'commentaire': instance.commentaire,
      'compost_nom': instance.compostNom,
    };
