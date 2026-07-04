import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/bac_compost.dart';
import '../repositories/bac_repository.dart';

final bacRepositoryProvider = Provider<BacRepository>((ref) {
  return BacRepository();
});

// Bacs par compost - provider simple pour le watch
final bacsByCompostProvider =
    FutureProvider.family<List<BacCompost>, String>((ref, compostId) async {
  final repo = ref.watch(bacRepositoryProvider);
  return await repo.getAll(compostId: compostId);
});

// Notifier CRUD - utilise un provider séparé pour les actions
final bacActionProvider =
    Provider.family<BacRepository, String>((ref, compostId) {
  return BacRepository();
});
