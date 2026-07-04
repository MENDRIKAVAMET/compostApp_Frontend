import 'package:freezed_annotation/freezed_annotation.dart';

part 'bac_compost.freezed.dart';
part 'bac_compost.g.dart';

@freezed
class BacCompost with _$BacCompost {
  const factory BacCompost({
    required String id,
    @JsonKey(name: 'compost_id') required String compostId,
    required String nom,
    @JsonKey(name: 'capacite_kg') double? capaciteKg,
    required String statut,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _BacCompost;

  factory BacCompost.fromJson(Map<String, dynamic> json) =>
      _$BacCompostFromJson(json);
}
