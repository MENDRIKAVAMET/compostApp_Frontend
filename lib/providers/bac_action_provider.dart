import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/bac_action_repository.dart';

final bacActionRepositoryProvider = Provider<BacActionRepository>((ref) {
  return BacActionRepository();
});

final bacActionNotifierProvider =
    AsyncNotifierProvider<BacActionNotifier, void>(() {
  return BacActionNotifier();
});

class BacActionNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> addDechet({
    required String bacId,
    required String compostId,
    required String typeDechetId,
    required double quantite,
    String unite = 'kg',
    String? commentaire,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(bacActionRepositoryProvider);
      await repo.addDechet(
        bacId: bacId,
        compostId: compostId,
        typeDechetId: typeDechetId,
        quantite: quantite,
        unite: unite,
        commentaire: commentaire,
      );
    });
  }

  Future<void> retourner(String bacId) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(bacActionRepositoryProvider);
      await repo.retourner(bacId);
    });
  }

  Future<void> vider(String bacId) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(bacActionRepositoryProvider);
      await repo.vider(bacId);
    });
  }
}
