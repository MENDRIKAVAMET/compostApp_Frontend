import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/bac_compost.dart';
import '../../providers/bac_provider.dart';
import '../../providers/bac_stats_provider.dart';
import '../../providers/bac_action_provider.dart';
import '../../widgets/add_dechet_bac_sheet.dart';
import '../../providers/stats_provider.dart';

class BacDetailScreen extends ConsumerWidget {
  final String bacId;
  final String? compostId;

  const BacDetailScreen({
    super.key,
    required this.bacId,
    required this.compostId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bacsAsync = ref.watch(bacsByCompostProvider(''));
    final theme = Theme.of(context);
    final remplissageAsync = ref.watch(remplissageBacProvider(bacId));
    final actionsStatsAsync = ref.watch(actionsBacStatsProvider(bacId));

    final bac = bacsAsync.when(
      data: (bacs) => bacs.firstWhere(
        (b) => b.id == bacId,
        orElse: () => BacCompost(
          id: bacId,
          compostId: '',
          nom: 'Chargement...',
          statut: 'actif',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      ),
      loading: () => BacCompost(
        id: bacId,
        compostId: '',
        nom: 'Chargement...',
        statut: 'actif',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      error: (_, __) => BacCompost(
        id: bacId,
        compostId: '',
        nom: 'Erreur',
        statut: 'actif',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    );

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 140,
            floating: false,
            pinned: true,
            backgroundColor: const Color(0xFFC8E6C9),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                bac.nom,
                style: const TextStyle(
                  color: Color(0xFF1B5E20),
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: Container(
                color: const Color(0xFFC8E6C9),
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _StatusBadge(statut: bac.statut),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Color(0xFF1B5E20)),
              onPressed: () => context.pop(),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit, color: Color(0xFF1B5E20)),
                onPressed: () => _showEditDialog(context, ref, bac),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Remplissage
                  remplissageAsync.when(
                    data: (taux) => _StatCard(
                      icon: Icons.delete_outline,
                      label: 'Taux de remplissage',
                      value: '${taux.toStringAsFixed(1)}%',
                      color: taux > 80
                          ? Colors.red
                          : taux > 50
                              ? Colors.orange
                              : const Color(0xFF4CAF50),
                      progress: taux / 100,
                    ),
                    loading: () => const _LoadingStatCard(),
                    error: (_, __) => const _StatCard(
                      icon: Icons.delete_outline,
                      label: 'Taux de remplissage',
                      value: 'N/A',
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 12),

// Actions
                  actionsStatsAsync.when(
                    data: (stats) => _StatCard(
                      icon: Icons.refresh,
                      label: 'Fréquence des actions',
                      value:
                          '${(stats['frequence'] ?? 0.0).toStringAsFixed(1)} /semaine',
                      color: Colors.blue,
                      subtitle: '${stats['count'] ?? 0} actions',
                    ),
                    loading: () => const _LoadingStatCard(),
                    error: (_, __) => const _StatCard(
                      icon: Icons.refresh,
                      label: 'Fréquence des actions',
                      value: 'N/A',
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 12),
                  actionsStatsAsync.when(
                    data: (stats) => _StatCard(
                      icon: Icons.refresh,
                      label: 'Fréquence des actions',
                      value:
                          '${(stats['frequence'] ?? 0.0).toStringAsFixed(1)} /semaine',
                      color: Colors.blue,
                      subtitle: '${stats['count'] ?? 0} actions',
                    ),
                    loading: () => const _LoadingStatCard(),
                    error: (_, __) => const _StatCard(
                      icon: Icons.refresh,
                      label: 'Fréquence des actions',
                      value: '-',
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _StatCard(
                    icon: Icons.speed,
                    label: 'Capacité',
                    value: bac.capaciteKg != null && bac.capaciteKg! > 0
                        ? '${bac.capaciteKg!.toStringAsFixed(0)} kg'
                        : 'Non définie',
                    color: const Color(0xFF9C27B0),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Actions rapides',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1B5E20),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _ActionButton(
                          icon: Icons.add,
                          label: 'Ajouter déchet',
                          color: const Color(0xFF4CAF50),
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              builder: (context) => AddDechetBacSheet(
                                bac: bac,
                                compostId: compostId ?? bac.compostId,
                                onSuccess: () {
                                  // Refresh les stats après ajout
                                  ref.invalidate(
                                      bacRemplissageProvider(bac.id));
                                  ref.invalidate(bacActionsProvider(bac.id));
                                  ref.invalidate(bacsByCompostProvider(''));
                                },
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ActionButton(
                          icon: Icons.refresh,
                          label: 'Retourner',
                          color: Colors.orange,
                          onTap: () async {
                            await ref
                                .read(bacActionNotifierProvider.notifier)
                                .retourner(bac.id);
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Bac retourné !')),
                              );
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ActionButton(
                          icon: Icons.delete,
                          label: 'Vider',
                          color: Colors.red,
                          onTap: () => _confirmVider(context, ref, bac),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  void _showEditDialog(BuildContext context, WidgetRef ref, BacCompost bac) {
    final nomController = TextEditingController(text: bac.nom);
    final capaciteController = TextEditingController(
      text: bac.capaciteKg?.toString() ?? '',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Modifier le bac'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nomController,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: capaciteController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Capacité (kg)'),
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
              Navigator.pop(context);
            },
            child: const Text('Sauvegarder'),
          ),
        ],
      ),
    );
  }

  void _confirmVider(BuildContext context, WidgetRef ref, BacCompost bac) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Vider le bac ?'),
        content: Text('Voulez-vous vraiment vider "${bac.nom}" ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              await ref.read(bacActionNotifierProvider.notifier).vider(bac.id);
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Bac vidé')),
                );
                // Refresh les stats
                ref.invalidate(bacRemplissageProvider(bac.id));
              }
            },
            child: const Text('Vider'),
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String statut;

  const _StatusBadge({required this.statut});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (statut) {
      case 'actif':
        color = const Color(0xFF4CAF50);
        break;
      case 'plein':
        color = Colors.orange;
        break;
      case 'maintenance':
        color = Colors.red;
        break;
      default:
        color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        statut.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final String? subtitle;
  final double? progress;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    this.subtitle,
    this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const Spacer(),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B5E20),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
              ),
            ),
            if (progress != null) ...[
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.grey.shade200,
                valueColor: AlwaysStoppedAnimation<Color>(color),
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _LoadingStatCard extends StatelessWidget {
  const _LoadingStatCard();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: SizedBox(
          height: 80,
          child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
