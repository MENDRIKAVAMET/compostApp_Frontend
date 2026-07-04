import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/organisation.dart';
import '../../providers/organisation_provider.dart';
import '../../providers/site_provider.dart';
import '../../widgets/organisation_card.dart';
import '../../models/site_compostage.dart';

class OrganisationDetailScreen extends ConsumerStatefulWidget {
  final String id;

  const OrganisationDetailScreen({super.key, required this.id});

  @override
  ConsumerState<OrganisationDetailScreen> createState() =>
      _OrganisationDetailScreenState();
}

class _OrganisationDetailScreenState
    extends ConsumerState<OrganisationDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final orgAsync = ref.watch(organisationsProvider);
    final sitesAsync = ref.watch(siteNotifierProvider(widget.id));
    final theme = Theme.of(context);

    return orgAsync.when(
      data: (orgs) {
        final org = orgs.firstWhere(
          (o) => o.id == widget.id,
          orElse: () => Organisation(
            id: widget.id,
            nom: 'Chargement...',
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        );

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              // Header avec nom org
              SliverAppBar(
                expandedHeight: 120,
                floating: false,
                pinned: true,
                backgroundColor: const Color(0xFFC8E6C9),
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    org.nom,
                    style: const TextStyle(
                      color: Color(0xFF1B5E20),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  background: Container(
                    color: const Color(0xFFC8E6C9),
                  ),
                ),
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Color(0xFF1B5E20)),
                  onPressed: () => context.pop(),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Color(0xFF1B5E20)),
                    onPressed: () => _showEditDialog(context, org),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _confirmDelete(context, org),
                  ),
                ],
              ),

              // Info générales
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Info Générales',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF1B5E20),
                                ),
                              ),
                              const SizedBox(height: 12),
                              _InfoRow(
                                icon: Icons.location_on_outlined,
                                label: 'Location',
                                value: org.nom,
                              ),
                              const SizedBox(height: 8),
                              _InfoRow(
                                icon: Icons.person_outline,
                                label: 'Responsable',
                                value: 'Vous', // TODO: connecter avec membres
                              ),
                              const SizedBox(height: 8),
                              _InfoRow(
                                icon: Icons.calendar_today_outlined,
                                label: 'Créée le',
                                value:
                                    '${org.createdAt.day}/${org.createdAt.month}/${org.createdAt.year}',
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Section Sites
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Sites de Compostage',
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF1B5E20),
                            ),
                          ),
                          TextButton(
                            onPressed: () => _showCreateSiteDialog(context),
                            child: const Text('+ Ajouter'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),

              // Liste des sites
              sitesAsync.when(
                data: (sites) {
                  if (sites.isEmpty) {
                    return SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 64,
                                color: Colors.grey.shade400,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Aucun site',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: Colors.grey.shade600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Ajoutez votre premier site',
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
                        final site = sites[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 6,
                          ),
                          child: ListTile(
                            leading: Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: const Color(0xFF4CAF50).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.location_on,
                                color: Color(0xFF4CAF50),
                              ),
                            ),
                            title: Text(
                              site.nom,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1B5E20),
                              ),
                            ),
                            subtitle: Text(
                              'Site de compostage',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12,
                              ),
                            ),
                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Color(0xFF4CAF50),
                            ),
                            onTap: () {
                              ref.read(selectedSiteProvider.notifier).state =
                                  site;
                              context.push('/sites/${site.id}/composts');
                            },
                          ),
                        );
                      },
                      childCount: sites.length,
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
                          .read(siteNotifierProvider(widget.id).notifier)
                          .refresh(),
                      child: const Text('Réessayer'),
                    ),
                  ),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
        );
      },
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (_, __) => Scaffold(
        appBar: AppBar(title: const Text('Erreur')),
        body:
            const Center(child: Text('Impossible de charger l\'organisation')),
      ),
    );
  }

  void _showEditDialog(BuildContext context, Organisation org) {
    final nomController = TextEditingController(text: org.nom);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Modifier l\'organisation'),
        content: TextField(
          controller: nomController,
          decoration: const InputDecoration(labelText: 'Nom'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () async {
              await ref
                  .read(organisationNotifierProvider.notifier)
                  .editOrganisation(
                    org.id,
                    nom: nomController.text,
                  );
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Sauvegarder'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, Organisation org) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer ?'),
        content: Text('Voulez-vous vraiment supprimer "${org.nom}" ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              await ref
                  .read(organisationNotifierProvider.notifier)
                  .delete(org.id);
              if (context.mounted) {
                Navigator.pop(context);
                context.pop(); // Retour à la liste
              }
            },
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }

  void _showCreateSiteDialog(BuildContext context) {
    final nomController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nouveau Site'),
        content: TextField(
          controller: nomController,
          decoration: const InputDecoration(
            labelText: 'Nom du site',
            hintText: 'Ex: Jardins de la Vallée',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () async {
              if (nomController.text.isEmpty) return;
              await ref.read(siteNotifierProvider(widget.id).notifier).create(
                    nom: nomController.text,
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

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF4CAF50)),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 14,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
