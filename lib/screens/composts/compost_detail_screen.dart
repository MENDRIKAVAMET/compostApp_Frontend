import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/compost.dart';
import '../../providers/bac_provider.dart';
import '../../providers/compost_provider.dart';
import '../../providers/stats_provider.dart'; // ← SUPPRIME le doublon ligne 13
import '../../widgets/add_dechet_sheet.dart';
import '../../repositories/bac_repository.dart';
import '../../widgets/temperature_chart.dart';

class CompostDetailScreen extends ConsumerStatefulWidget {
  final String id;

  const CompostDetailScreen({super.key, required this.id});

  @override
  ConsumerState<CompostDetailScreen> createState() =>
      _CompostDetailScreenState();
}

class _CompostDetailScreenState extends ConsumerState<CompostDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final compostAsync = ref.watch(compostsBySiteProvider(''));
    final bacsAsync = ref.watch(bacsByCompostProvider(widget.id));
    final theme = Theme.of(context);
    final suiviAsync = ref.watch(suiviCompostProvider(widget.id));
    final maturiteAsync = ref.watch(maturiteCompostProvider(widget.id));

    final compost = ref.read(selectedCompostProvider) ??
        Compost(
          id: widget.id,
          siteId: '',
          nom: 'Chargement...',
          statut: 'actif',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Header compact (sans le graphique dedans)
          SliverAppBar(
            expandedHeight: 180,
            floating: false,
            pinned: true,
            backgroundColor: const Color(0xFFC8E6C9),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                compost.nom,
                style: const TextStyle(
                  color: Color(0xFF1B5E20),
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              background: Container(
                color: const Color(0xFFC8E6C9),
                padding: const EdgeInsets.fromLTRB(12, 50, 12, 50),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: maturiteAsync.when(
                        data: (score) => _MetricCard(
                          icon: Icons.eco,
                          label: 'Maturité',
                          value: '$score%',
                          color: score >= 80
                              ? const Color(0xFF4CAF50)
                              : score >= 50
                                  ? Colors.orange
                                  : Colors.red,
                        ),
                        loading: () => const _LoadingStatCard(),
                        error: (_, __) => const _MetricCard(
                          icon: Icons.eco,
                          label: 'Maturité',
                          value: 'N/A',
                          color: Colors.grey,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: suiviAsync.when(
                        data: (data) {
                          if (data.isEmpty) {
                            return const _MetricCard(
                              icon: Icons.thermostat,
                              label: 'Température',
                              value: 'N/A',
                              color: Colors.grey,
                            );
                          }
                          final lastTemp = (data.last['temperature'] ??
                                  data.last['temp'] ??
                                  0.0)
                              .toDouble();
                          return _MetricCard(
                            icon: Icons.thermostat,
                            label: 'Température',
                            value: '${lastTemp.toStringAsFixed(1)}°C',
                            color: lastTemp > 65
                                ? Colors.red
                                : lastTemp > 55
                                    ? Colors.orange
                                    : const Color(0xFF4CAF50),
                          );
                        },
                        loading: () => const _LoadingStatCard(),
                        error: (_, __) => const _MetricCard(
                          icon: Icons.thermostat,
                          label: 'Température',
                          value: 'N/A',
                          color: Colors.grey,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: suiviAsync.when(
                        data: (data) {
                          if (data.isEmpty) {
                            return const _MetricCard(
                              icon: Icons.water_drop,
                              label: 'Humidité',
                              value: 'N/A',
                              color: Colors.grey,
                            );
                          }
                          final lastHum =
                              (data.last['humidite'] ?? data.last['hum'] ?? 0.0)
                                  .toDouble();
                          return _MetricCard(
                            icon: Icons.water_drop,
                            label: 'Humidité',
                            value: '${lastHum.toStringAsFixed(1)}%',
                            color: lastHum < 40
                                ? Colors.orange
                                : lastHum > 70
                                    ? Colors.blue
                                    : const Color(0xFF4CAF50),
                          );
                        },
                        loading: () => const _LoadingStatCard(),
                        error: (_, __) => const _MetricCard(
                          icon: Icons.water_drop,
                          label: 'Humidité',
                          value: 'N/A',
                          color: Colors.grey,
                        ),
                      ),
                    ),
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
                onPressed: () => _showEditDialog(context, compost),
              ),
            ],
          ),

          // Section Bacs (supprimé les mocks 42°C, 62%, 85%)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Bacs de Compost',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1B5E20),
                        ),
                      ),
                      TextButton(
                        onPressed: () => _showCreateBacDialog(context),
                        child: const Text('+ Ajouter'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),

          // Liste des bacs
          bacsAsync.when(
            data: (bacs) {
              if (bacs.isEmpty) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        children: [
                          Icon(
                            Icons.delete_outline,
                            size: 64,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Aucun bac',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: Colors.grey.shade600,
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
                    final bac = bacs[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 6),
                      child: ListTile(
                        leading: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: _getBacColor(bac.statut).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.delete,
                            color: _getBacColor(bac.statut),
                          ),
                        ),
                        title: Text(
                          bac.nom,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1B5E20),
                          ),
                        ),
                        subtitle: Text(
                          'Capacité: ${bac.capaciteKg?.toStringAsFixed(0) ?? '-'} kg',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                        trailing: _StatusBadge(
                          statut: bac.statut,
                          small: true,
                        ),
                        onTap: () {
                          context.push('/bacs/${bac.id}',
                              extra: {'compostId': compost.id});
                        },
                      ),
                    );
                  },
                  childCount: bacs.length,
                ),
              );
            },
            loading: () => const SliverToBoxAdapter(
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (_, __) => SliverToBoxAdapter(
              child: Center(
                child: TextButton(
                  onPressed: () =>
                      ref.invalidate(bacsByCompostProvider(widget.id)),
                  child: const Text('Réessayer'),
                ),
              ),
            ),
          ),

          // ← GRAPHIQUE HISTORIQUE (déplacé ici, hors du FlexibleSpaceBar)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Historique 30 jours',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1B5E20),
                    ),
                  ),
                  const SizedBox(height: 12),
                  suiviAsync.when(
                    data: (data) => data.isEmpty
                        ? Container(
                            height: 200,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Center(
                                child: Text('Pas encore de données')),
                          )
                        : Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: TemperatureChart(data: data),
                          ),
                    loading: () => const SizedBox(
                        height: 200,
                        child: Center(child: CircularProgressIndicator())),
                    error: (_, __) => Container(
                      height: 200,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(child: Text('Erreur de chargement')),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Recommandations
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  Text(
                    'Recommandations',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1B5E20),
                    ),
                  ),
                  const SizedBox(height: 12),
                  suiviAsync.when(
                    data: (data) {
                      if (data.isEmpty) return const SizedBox();
                      final last = data.last;
                      final temp = (last['temperature'] ?? last['temp'] ?? 0.0)
                          .toDouble();
                      final hum =
                          (last['humidite'] ?? last['hum'] ?? 0.0).toDouble();

                      List<String> reco = [];
                      if (temp < 55)
                        reco.add(
                            '🔥 Température trop basse — ajoutez des matières vertes');
                      if (temp > 65)
                        reco.add(
                            '❄️ Température trop haute — aérez le compost');
                      if (hum < 40)
                        reco.add('💧 Trop sec — arrosez légèrement');
                      if (hum > 70)
                        reco.add(
                            '🌬️ Trop humide — ajoutez des matières sèches');
                      if (reco.isEmpty)
                        reco.add('✅ Tout va bien ! Continuez comme ça');

                      return Column(
                        children: reco
                            .map((r) => Card(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 6),
                                  child: ListTile(
                                    leading: const Icon(Icons.lightbulb,
                                        color: Color(0xFF4CAF50)),
                                    title: Text(r,
                                        style: const TextStyle(
                                            color: Color(0xFF1B5E20))),
                                  ),
                                ))
                            .toList(),
                      );
                    },
                    loading: () => const SizedBox(),
                    error: (_, __) => const SizedBox(),
                  ),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => AddDechetSheet(compost: compost),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Ajouter Déchet'),
      ),
    );
  }

  Color _getBacColor(String statut) {
    switch (statut) {
      case 'actif':
        return const Color(0xFF4CAF50);
      case 'plein':
        return Colors.orange;
      case 'maintenance':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void _showEditDialog(BuildContext context, Compost compost) {
    final nomController = TextEditingController(text: compost.nom);
    String selectedStatut = compost.statut;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Modifier le compost'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nomController,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedStatut,
              decoration: const InputDecoration(labelText: 'Statut'),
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
              Navigator.pop(context);
            },
            child: const Text('Sauvegarder'),
          ),
        ],
      ),
    );
  }

  void _showCreateBacDialog(BuildContext context) {
    final nomController = TextEditingController();
    final capaciteController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nouveau Bac'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nomController,
              decoration: const InputDecoration(
                labelText: 'Nom',
                hintText: 'Ex: Bac #1',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: capaciteController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Capacité (kg)',
                hintText: '100',
              ),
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
              final repo = BacRepository();
              await repo.create(
                compostId: widget.id,
                nom: nomController.text,
                capaciteKg: double.tryParse(capaciteController.text),
              );
              ref.invalidate(bacsByCompostProvider(widget.id));
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Créer'),
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String statut;
  final bool small;

  const _StatusBadge({required this.statut, this.small = false});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (statut) {
      case 'actif':
        color = const Color(0xFF4CAF50);
        break;
      case 'en_pause':
        color = Colors.orange;
        break;
      case 'termine':
        color = Colors.grey;
        break;
      default:
        color = Colors.blue;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 8 : 12,
        vertical: small ? 2 : 4,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(small ? 4 : 8),
      ),
      child: Text(
        statut.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: small ? 10 : 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1B5E20),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingStatCard extends StatelessWidget {
  const _LoadingStatCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const SizedBox(
        height: 60,
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      ),
    );
  }
}
