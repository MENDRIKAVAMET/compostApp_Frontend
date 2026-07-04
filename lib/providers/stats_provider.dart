import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/alerte.dart';
import '../repositories/stats_repository.dart';

final statsRepositoryProvider = Provider<StatsRepository>((ref) {
  return StatsRepository();
});

// Alertes
final alertesProvider = FutureProvider<List<Alerte>>((ref) async {
  final repo = ref.watch(statsRepositoryProvider);
  return await repo.getAlertes();
});

// Composts actifs
final compostsActifsProvider = FutureProvider<List<dynamic>>((ref) async {
  final repo = ref.watch(statsRepositoryProvider);
  return await repo.getCompostsActifs();
});

// ← NOUVEAU : Suivi compost (temp/humidité)
final suiviCompostProvider =
    FutureProvider.family<List<Map<String, dynamic>>, String>(
        (ref, compostId) async {
  final repo = ref.watch(statsRepositoryProvider);
  return await repo.getSuiviCompost(compostId, limit: 30);
});

// ← NOUVEAU : Maturité compost
final maturiteCompostProvider =
    FutureProvider.family<int, String>((ref, compostId) async {
  final repo = ref.watch(statsRepositoryProvider);
  return await repo.getMaturiteCompost(compostId);
});

// ← NOUVEAU : Remplissage bac
final remplissageBacProvider =
    FutureProvider.family<double, String>((ref, bacId) async {
  final repo = ref.watch(statsRepositoryProvider);
  return await repo.getRemplissageBac(bacId);
});

// ← NOUVEAU : Actions bac
final actionsBacStatsProvider =
    FutureProvider.family<Map<String, dynamic>, String>((ref, bacId) async {
  final repo = ref.watch(statsRepositoryProvider);
  return await repo.getActionsBac(bacId);
});
