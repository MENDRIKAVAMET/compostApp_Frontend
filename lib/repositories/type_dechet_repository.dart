import 'package:dio/dio.dart';
import '../constants/api.dart';
import '../models/type_dechet.dart';
import '../utils/dio_client.dart';

class TypeDechetRepository {
  final Dio _dio = DioClient.dio;

  Future<List<TypeDechet>> getAll() async {
    final response = await _dio.get(ApiConstants.typeDechets);
    final data = response.data['data'] as List;
    return data.map((e) => TypeDechet.fromJson(e)).toList();
  }
}
