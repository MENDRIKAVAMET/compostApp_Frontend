import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/compost.dart';
import '../repositories/compost_repository.dart';

final compostRepositoryProvider = Provider<CompostRepository>((ref) {
  return CompostRepository();
});

// Composts par site
final compostsBySiteProvider =
    FutureProvider.family<List<Compost>, String>((ref, siteId) async {
  final repo = ref.watch(compostRepositoryProvider);
  return await repo.getAll(siteId: siteId);
});

// Compost sélectionné
final selectedCompostProvider = StateProvider<Compost?>((ref) => null);

// Notifier CRUD
final compostNotifierProvider =
    AsyncNotifierProvider.family<CompostNotifier, List<Compost>, String>(() {
  return CompostNotifier();
});

class CompostNotifier extends FamilyAsyncNotifier<List<Compost>, String> {
  @override
  Future<List<Compost>> build(String arg) async {
    final repo = ref.read(compostRepositoryProvider);
    return await repo.getAll(siteId: arg);
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(compostRepositoryProvider);
      return await repo.getAll(siteId: arg);
    });
  }

  Future<void> create({
    required String nom,
    required String statut,
    DateTime? dateDemarrage,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(compostRepositoryProvider);
      await repo.create(
        siteId: arg,
        nom: nom,
        statut: statut,
        dateDemarrage: dateDemarrage,
      );
      return await repo.getAll(siteId: arg);
    });
  }

  Future<void> editCompost(
    String id, {
    String? nom,
    String? statut,
    DateTime? dateDemarrage,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(compostRepositoryProvider);
      await repo.editCompost(id,
          nom: nom, statut: statut, dateDemarrage: dateDemarrage);
      return await repo.getAll(siteId: arg);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(compostRepositoryProvider);
      await repo.delete(id);
      return await repo.getAll(siteId: arg);
    });
  }
}
