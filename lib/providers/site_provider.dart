import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/site_compostage.dart';
import '../repositories/site_repository.dart';

final siteRepositoryProvider = Provider<SiteRepository>((ref) {
  return SiteRepository();
});

// Sites par organisation
final sitesByOrganisationProvider =
    FutureProvider.family<List<SiteCompostage>, String>((ref, orgId) async {
  final repo = ref.watch(siteRepositoryProvider);
  return await repo.getAll(organisationId: orgId);
});

// Site sélectionné
final selectedSiteProvider = StateProvider<SiteCompostage?>((ref) => null);

// ✅ CORRIGÉ : FamilyAsyncNotifier au lieu de AsyncNotifier
final siteNotifierProvider =
    AsyncNotifierProvider.family<SiteNotifier, List<SiteCompostage>, String>(
        () {
  return SiteNotifier();
});

// ✅ CORRIGÉ : Hérite de FamilyAsyncNotifier avec les 2 types génériques
class SiteNotifier extends FamilyAsyncNotifier<List<SiteCompostage>, String> {
  @override
  Future<List<SiteCompostage>> build(String arg) async {
    // arg = organisationId passé par .family
    final repo = ref.read(siteRepositoryProvider);
    return await repo.getAll(organisationId: arg);
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(siteRepositoryProvider);
      return await repo.getAll(organisationId: arg);
    });
  }

  Future<void> create({required String nom}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(siteRepositoryProvider);
      await repo.create(organisationId: arg, nom: nom);
      return await repo.getAll(organisationId: arg);
    });
  }

  Future<void> editSite(String id, {String? nom}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(siteRepositoryProvider);
      await repo.editSite(id, nom: nom);
      return await repo.getAll(organisationId: arg);
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(siteRepositoryProvider);
      await repo.delete(id);
      return await repo.getAll(organisationId: arg);
    });
  }
}
