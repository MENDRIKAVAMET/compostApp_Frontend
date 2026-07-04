import 'package:dio/dio.dart';
import '../constants/api.dart';
import '../models/site_compostage.dart';
import '../utils/dio_client.dart';

class SiteRepository {
  final Dio _dio = DioClient.dio;

  Future<List<SiteCompostage>> getAll({String? organisationId}) async {
    final query =
        organisationId != null ? '?organisation_id=$organisationId' : '';
    final response = await _dio.get('${ApiConstants.sites}$query');
    final data = response.data['data'] as List;
    return data.map((e) => SiteCompostage.fromJson(e)).toList();
  }

  Future<SiteCompostage> getById(String id) async {
    final response = await _dio.get('${ApiConstants.sites}/$id');
    return SiteCompostage.fromJson(response.data['data']);
  }

  Future<SiteCompostage> create({
    required String organisationId,
    required String nom,
  }) async {
    final response = await _dio.post(
      ApiConstants.sites,
      data: {
        'organisation_id': organisationId,
        'nom': nom,
      },
    );
    return SiteCompostage.fromJson(response.data['data']);
  }

  Future<SiteCompostage> editSite(String id, {String? nom}) async {
    final body = <String, dynamic>{};
    if (nom != null) body['nom'] = nom;

    final response = await _dio.patch(
      '${ApiConstants.sites}/$id',
      data: body,
    );
    return SiteCompostage.fromJson(response.data['data']);
  }

  Future<void> delete(String id) async {
    await _dio.delete('${ApiConstants.sites}/$id');
  }
}
