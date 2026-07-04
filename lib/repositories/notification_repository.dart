import 'package:dio/dio.dart';
import '../constants/api.dart';
import '../models/notification.dart';
import '../utils/dio_client.dart';

class NotificationRepository {
  final Dio _dio = DioClient.dio;

  Future<List<Notification>> getAll() async {
    final response = await _dio.get(ApiConstants.notifications);
    final data = response.data['data'] as List;
    return data.map((e) => Notification.fromJson(e)).toList();
  }

  Future<Notification> markAsRead(String id) async {
    final response = await _dio.put(
      '${ApiConstants.notifications}/$id',
      data: {'lu': true},
    );
    return Notification.fromJson(response.data['data']);
  }

  Future<void> delete(String id) async {
    await _dio.delete('${ApiConstants.notifications}/$id');
  }
}
