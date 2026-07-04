import 'package:freezed_annotation/freezed_annotation.dart';

part 'site_compostage.freezed.dart';
part 'site_compostage.g.dart';

@freezed
class SiteCompostage with _$SiteCompostage {
  const factory SiteCompostage({
    required String id,
    @JsonKey(name: 'organisation_id') required String organisationId,
    required String nom,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _SiteCompostage;

  factory SiteCompostage.fromJson(Map<String, dynamic> json) =>
      _$SiteCompostageFromJson(json);
}
