import 'package:dio/dio.dart';
import '../constants/api.dart';
import '../models/dechet.dart';
import '../utils/dio_client.dart';

class DechetRepository {
  final Dio _dio = DioClient.dio;

  Future<List<Dechet>> getAll(
      {String? compostId, String? utilisateurId}) async {
    final query = <String, String>{};
    if (compostId != null) query['compost_id'] = compostId;
    if (utilisateurId != null) query['utilisateur_id'] = utilisateurId;

    final response = await _dio.get(
      ApiConstants.dechets,
      queryParameters: query.isNotEmpty ? query : null,
    );
    final data = response.data['data'] as List;
    return data.map((e) => Dechet.fromJson(e)).toList();
  }

  Future<Dechet> create({
    required String compostId,
    required String typeDechetId,
    required double quantite,
    String unite = 'kg',
    DateTime? dateAjout,
    String? commentaire,
    String syncStatus = 'synced',
  }) async {
    final body = {
      'compost_id': compostId,
      'type_dechet_id': typeDechetId,
      'quantite': quantite,
      'unite': unite,
      'sync_status': syncStatus,
    };
    if (dateAjout != null) body['date_ajout'] = dateAjout.toIso8601String();
    if (commentaire != null) body['commentaire'] = commentaire;

    final response = await _dio.post(ApiConstants.dechets, data: body);
    return Dechet.fromJson(response.data['data']);
  }

  Future<Dechet> editDechet(
    String id, {
    double? quantite,
    String? unite,
    String? commentaire,
    String? syncStatus,
  }) async {
    final body = <String, dynamic>{};
    if (quantite != null) body['quantite'] = quantite;
    if (unite != null) body['unite'] = unite;
    if (commentaire != null) body['commentaire'] = commentaire;
    if (syncStatus != null) body['sync_status'] = syncStatus;

    final response =
        await _dio.patch('${ApiConstants.dechets}/$id', data: body);
    return Dechet.fromJson(response.data['data']);
  }

  Future<void> delete(String id) async {
    await _dio.delete('${ApiConstants.dechets}/$id');
  }
}
