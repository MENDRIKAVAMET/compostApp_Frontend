import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/bac_stats.dart';
import '../repositories/bac_stats_repository.dart';

final bacStatsRepositoryProvider = Provider<BacStatsRepository>((ref) {
  return BacStatsRepository();
});

final bacRemplissageProvider =
    FutureProvider.family<BacStats, String>((ref, bacId) async {
  final repo = ref.watch(bacStatsRepositoryProvider);
  return await repo.getRemplissage(bacId);
});

final bacActionsProvider =
    FutureProvider.family<BacStats, String>((ref, bacId) async {
  final repo = ref.watch(bacStatsRepositoryProvider);
  return await repo.getActions(bacId);
});
