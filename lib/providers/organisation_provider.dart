import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/organisation.dart';
import '../repositories/organisation_repository.dart';
import '../repositories/site_repository.dart';
import '../repositories/utilisateur_organisation_repository.dart';

final organisationRepositoryProvider = Provider<OrganisationRepository>((ref) {
  return OrganisationRepository();
});

final siteRepositoryProvider = Provider<SiteRepository>((ref) {
  return SiteRepository();
});

final utilisateurOrganisationRepositoryProvider =
    Provider<UtilisateurOrganisationRepository>((ref) {
  return UtilisateurOrganisationRepository();
});

// Liste des organisations
final organisationsProvider = FutureProvider<List<Organisation>>((ref) async {
  final repo = ref.watch(organisationRepositoryProvider);
  return await repo.getAll();
});

// ← NOUVEAU : Comptage sites par org (API optimisée avec filtre)
final sitesCountProvider =
    FutureProvider.family<int, String>((ref, orgId) async {
  final repo = ref.watch(siteRepositoryProvider);
  final sites = await repo.getAll(organisationId: orgId); // ← FILTRE CÔTÉ API
  return sites.length;
});

// ← NOUVEAU : Comptage membres par org (API optimisée avec filtre)
final membresCountProvider =
    FutureProvider.family<int, String>((ref, orgId) async {
  final repo = ref.watch(utilisateurOrganisationRepositoryProvider);
  final membres = await repo.getAll(organisationId: orgId); // ← FILTRE CÔTÉ API
  return membres.length;
});

// Organisation sélectionnée (pour détail)
final selectedOrganisationProvider =
    StateProvider<Organisation?>((ref) => null);

// CRUD Notifier
final organisationNotifierProvider =
    AsyncNotifierProvider<OrganisationNotifier, List<Organisation>>(() {
  return OrganisationNotifier();
});

class OrganisationNotifier extends AsyncNotifier<List<Organisation>> {
  @override
  Future<List<Organisation>> build() async {
    final repo = ref.read(organisationRepositoryProvider);
    return await repo.getAll();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(organisationRepositoryProvider);
      return await repo.getAll();
    });
  }

  Future<void> create({required String nom, String? type}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(organisationRepositoryProvider);
      await repo.create(nom: nom, type: type);
      return await repo.getAll();
    });
  }

  Future<void> editOrganisation(String id, {String? nom, String? type}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(organisationRepositoryProvider);
      await repo.editOrganisation(id, nom: nom, type: type);
      return await repo.getAll();
    });
  }

  Future<void> delete(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(organisationRepositoryProvider);
      await repo.delete(id);
      return await repo.getAll();
    });
  }
}
