import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/utilisateur.dart';
import '../repositories/auth_repository.dart';
import '../utils/secure_storage.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

final authProvider = AsyncNotifierProvider<AuthNotifier, Utilisateur?>(() {
  return AuthNotifier();
});

class AuthNotifier extends AsyncNotifier<Utilisateur?> {
  @override
  Future<Utilisateur?> build() async {
    final token = await SecureStorage.getAccessToken();
    if (token == null) return null;

    try {
      final repo = ref.read(authRepositoryProvider);
      return await repo.getMe();
    } catch (e) {
      await SecureStorage.clearTokens();
      return null;
    }
  }

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(authRepositoryProvider);
      final response = await repo.login(email: email, password: password);

      // Extraction depuis response.data (AuthData)
      await SecureStorage.setAccessToken(response.data.accessToken);
      await SecureStorage.setRefreshToken(response.data.refreshToken);

      return response.data.utilisateur;
    });
  }

  Future<void> register({
    required String nom,
    required String prenom,
    required String email,
    required String password,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(authRepositoryProvider);
      final response = await repo.register(
        nom: nom,
        prenom: prenom,
        email: email,
        password: password,
      );

      await SecureStorage.setAccessToken(response.data.accessToken);
      await SecureStorage.setRefreshToken(response.data.refreshToken);

      return response.data.utilisateur;
    });
  }

  Future<void> logout() async {
    final repo = ref.read(authRepositoryProvider);
    await repo.logout();
    state = const AsyncValue.data(null);
  }
}
