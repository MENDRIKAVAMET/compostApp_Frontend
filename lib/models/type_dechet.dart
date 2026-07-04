import 'package:freezed_annotation/freezed_annotation.dart';

part 'type_dechet.freezed.dart';
part 'type_dechet.g.dart';

@freezed
class TypeDechet with _$TypeDechet {
  const factory TypeDechet({
    required String id,
    required String nom,
    required bool compostable,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _TypeDechet;

  factory TypeDechet.fromJson(Map<String, dynamic> json) =>
      _$TypeDechetFromJson(json);
}
