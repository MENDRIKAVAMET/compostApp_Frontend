import 'package:dio/dio.dart';
import '../constants/api.dart';
import '../models/alerte.dart';
import '../utils/dio_client.dart';

class StatsRepository {
  final Dio _dio = DioClient.dio;

  Future<List<Alerte>> getAlertes({String? organisationId}) async {
    final query =
        organisationId != null ? '?organisation_id=$organisationId' : '';
    final response = await _dio.get('${ApiConstants.statsAlertes}$query');
    final data = response.data['data'] as List;
    return data.map((e) => Alerte.fromJson(e)).toList();
  }

  Future<Map<String, dynamic>> getStatsDechets({
    String? compostId,
    bool parType = false,
  }) async {
    final query = <String, String>{};
    if (compostId != null) query['compost_id'] = compostId;
    if (parType) query['par_type'] = 'true';

    final response = await _dio.get(
      ApiConstants.statsDechets,
      queryParameters: query.isNotEmpty ? query : null,
    );
    return response.data['data'];
  }

  Future<List<dynamic>> getCompostsActifs() async {
    final response = await _dio.get(ApiConstants.statsCompostsActifs);
    return response.data['data'] as List;
  }

  Future<Map<String, dynamic>> getBilanOrganisation(
      String organisationId) async {
    final response =
        await _dio.get('${ApiConstants.statsBilan}/$organisationId/bilan');
    return response.data['data'];
  }

  // ← NOUVEAU : Suivi température/humidité
  Future<List<Map<String, dynamic>>> getSuiviCompost(String compostId,
      {int? limit}) async {
    final query = limit != null ? '?limit=$limit' : '';
    final response =
        await _dio.get('${ApiConstants.statsSuivi}/$compostId/suivi$query');
    final data = response.data['data'];
    if (data is List) {
      return data.map((e) => e as Map<String, dynamic>).toList();
    }
    return [];
  }

  // ← NOUVEAU : Maturité
  Future<int> getMaturiteCompost(String compostId) async {
    final response =
        await _dio.get('${ApiConstants.statsMaturite}/$compostId/maturite');
    final data = response.data['data'];
    if (data is Map) return (data['score'] ?? data['maturite'] ?? 0).toInt();
    if (data is int) return data;
    return 0;
  }

  // ← NOUVEAU : Remplissage bac
  Future<double> getRemplissageBac(String bacId) async {
    final response =
        await _dio.get('${ApiConstants.statsRemplissage}/$bacId/remplissage');
    final data = response.data['data'];
    if (data is Map)
      return (data['taux_remplissage'] ?? data['remplissage'] ?? 0.0)
          .toDouble();
    return 0.0;
  }

  // ← NOUVEAU : Actions bac
  Future<Map<String, dynamic>> getActionsBac(String bacId) async {
    final response =
        await _dio.get('${ApiConstants.statsActions}/$bacId/actions');
    final data = response.data['data'];
    if (data is Map) return Map<String, dynamic>.from(data); // ← CORRIGÉ
    return {'count': 0, 'frequence': 0.0};
  }
}
