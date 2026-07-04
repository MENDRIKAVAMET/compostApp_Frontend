import 'package:dio/dio.dart';
import '../constants/api.dart';
import '../models/organisation.dart';
import '../utils/dio_client.dart';

class OrganisationRepository {
  final Dio _dio = DioClient.dio;

  Future<List<Organisation>> getAll() async {
    final response = await _dio.get(ApiConstants.organisations);
    final data = response.data['data'] as List;
    return data.map((e) => Organisation.fromJson(e)).toList();
  }

  Future<Organisation> getById(String id) async {
    final response = await _dio.get('${ApiConstants.organisations}/$id');
    return Organisation.fromJson(response.data['data']);
  }

  Future<Organisation> create({required String nom, String? type}) async {
    final response = await _dio.post(
      ApiConstants.organisations,
      data: {
        'nom': nom,
        if (type != null) 'type': type,
      },
    );
    return Organisation.fromJson(response.data['data']);
  }

  Future<Organisation> editOrganisation(String id,
      {String? nom, String? type}) async {
    final body = <String, dynamic>{};
    if (nom != null) body['nom'] = nom;
    if (type != null) body['type'] = type;

    final response = await _dio.patch(
      '${ApiConstants.organisations}/$id',
      data: body,
    );
    return Organisation.fromJson(response.data['data']);
  }

  Future<void> delete(String id) async {
    await _dio.delete('${ApiConstants.organisations}/$id');
  }
}
