import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/compost.dart';
import '../../models/site_compostage.dart';
import '../../providers/compost_provider.dart';
import '../../providers/site_provider.dart';
import '../../providers/stats_provider.dart'; // ← AJOUTÉ
import '../../widgets/compost_card.dart';
import '../../widgets/add_dechet_sheet.dart';

class CompostsScreen extends ConsumerStatefulWidget {
  final String siteId;

  const CompostsScreen({super.key, required this.siteId});

  @override
  ConsumerState<CompostsScreen> createState() => _CompostsScreenState();
}

class _CompostsScreenState extends ConsumerState<CompostsScreen> {
  String _selectedFilter = 'tous';

  @override
  Widget build(BuildContext context) {
    final siteAsync = ref.watch(selectedSiteProvider);
    final compostsAsync = ref.watch(compostNotifierProvider(widget.siteId));
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: Container(
              color: const Color(0xFFC8E6C9),
              padding: const EdgeInsets.fromLTRB(16, 48, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back,
                            color: Color(0xFF1B5E20)),
                        onPressed: () => context.pop(),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          siteAsync?.nom ?? 'Composts',
                          style: const TextStyle(
                            color: Color(0xFF1B5E20),
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4CAF50),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Filtres',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 12),
                            ),
                            SizedBox(width: 4),
                            Icon(Icons.close, size: 14, color: Colors.white),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Sort pour', style: TextStyle(fontSize: 12)),
                            SizedBox(width: 4),
                            Icon(Icons.sort, size: 14),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Liste des composts
          compostsAsync.when(
            data: (composts) {
              final filtered = _selectedFilter == 'tous'
                  ? composts
                  : composts.where((c) => c.statut == _selectedFilter).toList();

              if (filtered.isEmpty) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(48),
                      child: Column(
                        children: [
                          Icon(
                            Icons.compost_outlined,
                            size: 64,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Aucun compost',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: Colors.grey.shade600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Ajoutez votre premier compost',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }

              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final compost = filtered[index];
                    // ← SUPPRIMÉ : plus de mocks
                    // ← AJOUTÉ : widget séparé avec stats réelles
                    return _CompostCardWithStats(compost: compost);
                  },
                  childCount: filtered.length,
                ),
              );
            },
            loading: () => const SliverToBoxAdapter(
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (_, __) => SliverToBoxAdapter(
              child: Center(
                child: TextButton(
                  onPressed: () => ref
                      .read(compostNotifierProvider(widget.siteId).notifier)
                      .refresh(),
                  child: const Text('Réessayer'),
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateCompostDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Nouveau Compost'),
      ),
    );
  }

  String _getStatusLabel(String statut) {
    switch (statut) {
      case 'actif':
        return 'En maturation';
      case 'en_pause':
        return 'En pause';
      case 'termine':
        return 'Terminé';
      default:
        return 'Inconnu';
    }
  }

  void _showCreateCompostDialog(BuildContext context) {
    final nomController = TextEditingController();
    String selectedStatut = 'actif';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nouveau Compost'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nomController,
              decoration: const InputDecoration(
                labelText: 'Nom',
                hintText: 'Ex: Pile Alpha',
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Statut'),
              value: selectedStatut,
              items: const [
                DropdownMenuItem(value: 'actif', child: Text('Actif')),
                DropdownMenuItem(value: 'en_pause', child: Text('En pause')),
                DropdownMenuItem(value: 'termine', child: Text('Terminé')),
              ],
              onChanged: (value) => selectedStatut = value!,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () async {
              if (nomController.text.isEmpty) return;
              await ref
                  .read(compostNotifierProvider(widget.siteId).notifier)
                  .create(
                    nom: nomController.text,
                    statut: selectedStatut,
                  );
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Créer'),
          ),
        ],
      ),
    );
  }
}

// ← NOUVEAU WIDGET : Stats réelles par compost
class _CompostCardWithStats extends ConsumerWidget {
  final Compost compost;

  const _CompostCardWithStats({required this.compost});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final maturiteAsync = ref.watch(maturiteCompostProvider(compost.id));
    final suiviAsync = ref.watch(suiviCompostProvider(compost.id));

    return maturiteAsync.when(
      data: (maturite) => suiviAsync.when(
        data: (suiviData) {
          // Calcul des stats
          final lastTemp = suiviData.isNotEmpty
              ? (suiviData.last['temperature'] ?? suiviData.last['temp'] ?? 0.0)
                  .toDouble()
              : 0.0;
          final lastHum = suiviData.isNotEmpty
              ? (suiviData.last['humidite'] ?? suiviData.last['hum'] ?? 0.0)
                  .toDouble()
              : 0.0;

          // Jours restants estimés (basé sur maturité)
          final joursRestants = maturite >= 100
              ? 'Compost mûr'
              : '~${((100 - maturite) / 5).ceil()} jours restants';

          return CompostCard(
            nom: compost.nom,
            description: _getStatusLabel(compost.statut),
            maturation: maturite,
            joursRestants: joursRestants,
            temperature:
                lastTemp > 0 ? lastTemp : null, // null si pas de données
            humidite: lastHum > 0 ? lastHum : null,
            volume: 1.2, // TODO: ajouter surface au modèle si besoin
            onTap: () {
              ref.read(selectedCompostProvider.notifier).state = compost;
              context.push('/composts/${compost.id}');
            },
            onAddDechet: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => AddDechetSheet(compost: compost),
              );
            },
          );
        },
        loading: () => CompostCard(
          nom: compost.nom,
          description: _getStatusLabel(compost.statut),
          maturation: maturite,
          joursRestants: 'Chargement...',
          temperature: null,
          humidite: null,
          volume: 1.2,
          onTap: () {
            ref.read(selectedCompostProvider.notifier).state = compost;
            context.push('/composts/${compost.id}');
          },
          onAddDechet: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) => AddDechetSheet(compost: compost),
            );
          },
        ),
        error: (_, __) => CompostCard(
          nom: compost.nom,
          description: _getStatusLabel(compost.statut),
          maturation: maturite,
          joursRestants: 'Erreur suivi',
          temperature: null,
          humidite: null,
          volume: 1.2,
          onTap: () {
            ref.read(selectedCompostProvider.notifier).state = compost;
            context.push('/composts/${compost.id}');
          },
          onAddDechet: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) => AddDechetSheet(compost: compost),
            );
          },
        ),
      ),
      loading: () => CompostCard(
        nom: compost.nom,
        description: _getStatusLabel(compost.statut),
        maturation: 0,
        joursRestants: 'Chargement...',
        temperature: null,
        humidite: null,
        volume: 1.2,
        onTap: () {
          ref.read(selectedCompostProvider.notifier).state = compost;
          context.push('/composts/${compost.id}');
        },
        onAddDechet: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => AddDechetSheet(compost: compost),
          );
        },
      ),
      error: (_, __) => CompostCard(
        nom: compost.nom,
        description: _getStatusLabel(compost.statut),
        maturation: 0,
        joursRestants: 'Erreur maturité',
        temperature: null,
        humidite: null,
        volume: 1.2,
        onTap: () {
          ref.read(selectedCompostProvider.notifier).state = compost;
          context.push('/composts/${compost.id}');
        },
        onAddDechet: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => AddDechetSheet(compost: compost),
          );
        },
      ),
    );
  }

  String _getStatusLabel(String statut) {
    switch (statut) {
      case 'actif':
        return 'En maturation';
      case 'en_pause':
        return 'En pause';
      case 'termine':
        return 'Terminé';
      default:
        return 'Inconnu';
    }
  }
}
