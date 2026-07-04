import 'package:dio/dio.dart';
import '../constants/api.dart';
import '../models/compost.dart';
import '../utils/dio_client.dart';

class CompostRepository {
  final Dio _dio = DioClient.dio;

  Future<List<Compost>> getAll({String? siteId}) async {
    final query = siteId != null ? '?site_id=$siteId' : '';
    final response = await _dio.get('${ApiConstants.composts}$query');
    final data = response.data['data'] as List;
    return data.map((e) => Compost.fromJson(e)).toList();
  }

  Future<Compost> getById(String id) async {
    final response = await _dio.get('${ApiConstants.composts}/$id');
    return Compost.fromJson(response.data['data']);
  }

  Future<Compost> create({
    required String siteId,
    required String nom,
    required String statut,
    DateTime? dateDemarrage,
  }) async {
    final body = {
      'site_id': siteId,
      'nom': nom,
      'statut': statut,
    };
    if (dateDemarrage != null) {
      body['date_demarrage'] = dateDemarrage.toIso8601String();
    }

    final response = await _dio.post(ApiConstants.composts, data: body);
    return Compost.fromJson(response.data['data']);
  }

  Future<Compost> editCompost(
    String id, {
    String? nom,
    String? statut,
    DateTime? dateDemarrage,
  }) async {
    final body = <String, dynamic>{};
    if (nom != null) body['nom'] = nom;
    if (statut != null) body['statut'] = statut;
    if (dateDemarrage != null)
      body['date_demarrage'] = dateDemarrage.toIso8601String();

    final response =
        await _dio.patch('${ApiConstants.composts}/$id', data: body);
    return Compost.fromJson(response.data['data']);
  }

  Future<void> delete(String id) async {
    await _dio.delete('${ApiConstants.composts}/$id');
  }
}
