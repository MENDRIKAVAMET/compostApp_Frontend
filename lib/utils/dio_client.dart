import 'package:dio/dio.dart';
import '../constants/api.dart';
import 'secure_storage.dart';
import 'dart:io';
import 'package:dio/io.dart';
import '../constants/api.dart';

class DioClient {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  static void setup() {
    dio.httpClientAdapter = IOHttpClientAdapter(
      createHttpClient: () {
        final client = HttpClient();
        client.badCertificateCallback =
            (X509Certificate cert, String host, int port) => true;
        return client;
      },
    );
  }

  static Dio get dio {
    _dio.interceptors.clear();

    // Interceptor pour ajouter le token
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await SecureStorage.getAccessToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (DioException error, handler) async {
          // Refresh token si 401
          if (error.response?.statusCode == 401) {
            final refreshToken = await SecureStorage.getRefreshToken();
            if (refreshToken != null) {
              try {
                final response = await _dio.post(
                  ApiConstants.refresh,
                  data: {'refresh_token': refreshToken},
                );
                final newAccessToken = response.data['data']['access_token'];
                await SecureStorage.setAccessToken(newAccessToken);

                // Retry la requête originale
                final opts = error.requestOptions;
                opts.headers['Authorization'] = 'Bearer $newAccessToken';
                final retryResponse = await _dio.fetch(opts);
                return handler.resolve(retryResponse);
              } catch (e) {
                await SecureStorage.clearTokens();
                // Redirection login gérée par le router
              }
            }
          }
          return handler.next(error);
        },
      ),
    );

    return _dio;
  }
}
