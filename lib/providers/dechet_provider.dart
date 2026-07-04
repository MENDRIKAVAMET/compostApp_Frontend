import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/dechet.dart';
import '../repositories/dechet_repository.dart';

final dechetRepositoryProvider = Provider<DechetRepository>((ref) {
  return DechetRepository();
});

// Déchets par compost
final dechetsByCompostProvider =
    FutureProvider.family<List<Dechet>, String>((ref, compostId) async {
  final repo = ref.watch(dechetRepositoryProvider);
  return await repo.getAll(compostId: compostId);
});

// Notifier pour ajouter un déchet
final dechetNotifierProvider =
    AsyncNotifierProvider<DechetNotifier, List<Dechet>>(() {
  return DechetNotifier();
});

class DechetNotifier extends AsyncNotifier<List<Dechet>> {
  @override
  Future<List<Dechet>> build() async {
    return [];
  }

  Future<void> addDechet({
    required String compostId,
    required String typeDechetId,
    required double quantite,
    String unite = 'kg',
    String? commentaire,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(dechetRepositoryProvider);
      await repo.create(
        compostId: compostId,
        typeDechetId: typeDechetId,
        quantite: quantite,
        unite: unite,
        commentaire: commentaire,
      );
      return await repo.getAll(compostId: compostId);
    });
  }
}
