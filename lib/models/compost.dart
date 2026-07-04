import 'package:freezed_annotation/freezed_annotation.dart';

part 'compost.freezed.dart';
part 'compost.g.dart';

@freezed
class Compost with _$Compost {
  const factory Compost({
    required String id,
    @JsonKey(name: 'site_id') required String siteId,
    required String nom,
    required String statut,
    @JsonKey(name: 'date_demarrage') DateTime? dateDemarrage,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _Compost;

  factory Compost.fromJson(Map<String, dynamic> json) =>
      _$CompostFromJson(json);
}
