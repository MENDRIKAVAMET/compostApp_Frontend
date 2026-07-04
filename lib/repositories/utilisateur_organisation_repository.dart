import 'package:dio/dio.dart';
import '../constants/api.dart';
import '../models/utilisateur_organisation.dart';
import '../utils/dio_client.dart';

class UtilisateurOrganisationRepository {
  final Dio _dio = DioClient.dio;

  Future<List<UtilisateurOrganisation>> getAll({String? organisationId}) async {
    final query =
        organisationId != null ? '?organisation_id=$organisationId' : '';
    final response =
        await _dio.get('${ApiConstants.utilisateurOrganisations}$query');
    final data = response.data['data'] as List;
    return data.map((e) => UtilisateurOrganisation.fromJson(e)).toList();
  }
}
