import 'package:dio/dio.dart';
import '../constants/api.dart';
import '../utils/dio_client.dart';

class BacActionRepository {
  final Dio _dio = DioClient.dio;

  /// Ajouter un déchet (utilise l'API /dechets existante)
  Future<void> addDechet({
    required String bacId,
    required String compostId,
    required String typeDechetId,
    required double quantite,
    String unite = 'kg',
    String? commentaire,
  }) async {
    await _dio.post(ApiConstants.dechets, data: {
      'compost_id': compostId,
      'type_dechet_id': typeDechetId,
      'quantite': quantite,
      'unite': unite,
      if (commentaire != null) 'commentaire': commentaire,
      'sync_status': 'synced',
    });
  }

  /// Retourner le compost — pas d'API spécifique, on simule avec un log
  Future<void> retourner(String bacId) async {
    // Pour l'instant, juste un log côté client
    // TODO: Créer une table d'actions dans le backend si besoin
    print('Retournement du bac $bacId');
  }

  /// Vider le bac — change le statut via PATCH /bacscompost/:id
  Future<void> vider(String bacId) async {
    await _dio.patch('${ApiConstants.bacs}/$bacId', data: {
      'statut': 'vide',
    });
  }
}
