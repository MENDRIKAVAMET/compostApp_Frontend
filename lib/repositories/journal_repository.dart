import 'package:dio/dio.dart';
import '../constants/api.dart';
import '../models/dechet.dart';
import '../models/journal_entry.dart';
import '../utils/dio_client.dart';

class JournalRepository {
  final Dio _dio = DioClient.dio;

  Future<List<JournalEntry>> getJournal(
      {String? utilisateurId, String? compostId}) async {
    // Récupère les déchets et les transforme en journal entries
    final query = <String, String>{};
    if (utilisateurId != null) query['utilisateur_id'] = utilisateurId;
    if (compostId != null) query['compost_id'] = compostId;

    final response = await _dio.get(
      ApiConstants.dechets,
      queryParameters: query.isNotEmpty ? query : null,
    );
    final data = response.data['data'] as List;

    // Enrichir avec les noms (mock pour l'instant, à remplacer par vraies données)
    return data.map((e) {
      final dechet = Dechet.fromJson(e);
      return JournalEntry(
        id: dechet.id,
        compostId: dechet.compostId,
        typeDechetId: dechet.typeDechetId,
        typeDechetNom: 'Déchets verts', // TODO: récupérer vrai nom
        quantite: dechet.quantite,
        unite: dechet.unite,
        dateAjout: dechet.dateAjout,
        commentaire: dechet.commentaire,
        compostNom: 'Compost Alpha', // TODO: récupérer vrai nom
      );
    }).toList();
  }
}
