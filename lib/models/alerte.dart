import 'package:freezed_annotation/freezed_annotation.dart';

part 'alerte.freezed.dart';
part 'alerte.g.dart';

@freezed
class Alerte with _$Alerte {
  const factory Alerte({
    @JsonKey(name: 'compost_id') String? compostId,
    @JsonKey(name: 'bac_id') String? bacId,
    @JsonKey(name: 'compost_nom') String? compostNom,
    @JsonKey(name: 'bac_nom') String? bacNom,
    @JsonKey(name: 'site_nom') String? siteNom,
    double? valeur,
    @JsonKey(name: 'date_mesure') DateTime? dateMesure,
    @JsonKey(name: 'type_alerte') required String typeAlerte,
    required String severite,
    required String message,
  }) = _Alerte;

  factory Alerte.fromJson(Map<String, dynamic> json) => _$AlerteFromJson(json);
}
