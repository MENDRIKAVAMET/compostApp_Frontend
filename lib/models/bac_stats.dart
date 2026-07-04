import 'package:freezed_annotation/freezed_annotation.dart';

part 'bac_stats.freezed.dart';
part 'bac_stats.g.dart';

@freezed
class BacStats with _$BacStats {
  const factory BacStats({
    @JsonKey(name: 'taux_remplissage') required double tauxRemplissage,
    @JsonKey(name: 'actions_count') required int actionsCount,
    @JsonKey(name: 'derniere_action') DateTime? derniereAction,
    @JsonKey(name: 'actions_par_semaine') double? actionsParSemaine,
  }) = _BacStats;

  factory BacStats.fromJson(Map<String, dynamic> json) =>
      _$BacStatsFromJson(json);
}
