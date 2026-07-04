import 'package:dio/dio.dart';
import '../constants/api.dart';
import '../models/bac_compost.dart';
import '../utils/dio_client.dart';

class BacRepository {
  final Dio _dio = DioClient.dio;

  Future<List<BacCompost>> getAll({String? compostId}) async {
    final query = compostId != null ? '?compost_id=$compostId' : '';
    final response = await _dio.get('${ApiConstants.bacs}$query');
    print('DEBUG Bacs: ${response.data}'); // ← AJOUTÉ
    final data = response.data['data'] as List;
    return data.map((e) => BacCompost.fromJson(e)).toList();
  }

  Future<BacCompost> create({
    required String compostId,
    required String nom,
    double? capaciteKg,
    String statut = 'actif',
  }) async {
    final body = <String, dynamic>{
      // ← CORRIGÉ : <String, dynamic>
      'compost_id': compostId,
      'nom': nom,
      'statut': statut,
    };
    if (capaciteKg != null)
      body['capacite_kg'] = capaciteKg; // ← Maintenant ça marche

    final response = await _dio.post(ApiConstants.bacs, data: body);
    return BacCompost.fromJson(response.data['data']);
  }

  Future<BacCompost> editBac(
    String id, {
    String? nom,
    double? capaciteKg,
    String? statut,
  }) async {
    final body = <String, dynamic>{}; // ← CORRIGÉ
    if (nom != null) body['nom'] = nom;
    if (capaciteKg != null) body['capacite_kg'] = capaciteKg;
    if (statut != null) body['statut'] = statut;

    final response = await _dio.patch('${ApiConstants.bacs}/$id', data: body);
    return BacCompost.fromJson(response.data['data']);
  }

  Future<void> delete(String id) async {
    await _dio.delete('${ApiConstants.bacs}/$id');
  }
}
