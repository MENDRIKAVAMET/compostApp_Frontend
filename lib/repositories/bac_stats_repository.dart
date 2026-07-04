import 'package:dio/dio.dart';
import '../constants/api.dart';
import '../models/bac_stats.dart';
import '../utils/dio_client.dart';

class BacStatsRepository {
  final Dio _dio = DioClient.dio;

  Future<BacStats> getRemplissage(String bacId) async {
    try {
      final response =
          await _dio.get('${ApiConstants.statsRemplissage}/$bacId/remplissage');
      print('DEBUG Remplissage: ${response.data}');

      final data = response.data['data'];

      // Si data est une liste vide ou null, retourner des valeurs par défaut
      if (data == null || (data is List && data.isEmpty)) {
        return BacStats(
          tauxRemplissage: 0.0,
          actionsCount: 0,
          actionsParSemaine: 0.0,
        );
      }

      // Si data est une liste avec un élément, prendre le premier
      if (data is List && data.isNotEmpty) {
        return BacStats.fromJson(data.first);
      }

      // Si data est un objet
      return BacStats.fromJson(data);
    } catch (e) {
      print('ERROR Remplissage: $e');
      return BacStats(
        tauxRemplissage: 0.0,
        actionsCount: 0,
        actionsParSemaine: 0.0,
      );
    }
  }

  Future<BacStats> getActions(String bacId) async {
    try {
      final response =
          await _dio.get('${ApiConstants.statsActions}/$bacId/actions');
      print('DEBUG Actions: ${response.data}');

      final data = response.data['data'];

      if (data == null || (data is List && data.isEmpty)) {
        return BacStats(
          tauxRemplissage: 0.0,
          actionsCount: 0,
          actionsParSemaine: 0.0,
        );
      }

      if (data is List && data.isNotEmpty) {
        return BacStats.fromJson(data.first);
      }

      return BacStats.fromJson(data);
    } catch (e) {
      print('ERROR Actions: $e');
      return BacStats(
        tauxRemplissage: 0.0,
        actionsCount: 0,
        actionsParSemaine: 0.0,
      );
    }
  }
}
