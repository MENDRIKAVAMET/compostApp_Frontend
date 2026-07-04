import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/organisation.dart';
import '../../providers/organisation_provider.dart';
import '../../widgets/organisation_card.dart';

class OrganisationsScreen extends ConsumerStatefulWidget {
  const OrganisationsScreen({super.key});

  @override
  ConsumerState<OrganisationsScreen> createState() =>
      _OrganisationsScreenState();
}

class _OrganisationsScreenState extends ConsumerState<OrganisationsScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final organisationsAsync = ref.watch(organisationNotifierProvider);
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Header vert style mockup
          SliverToBoxAdapter(
            child: Container(
              color: const Color(0xFFC8E6C9),
              padding: const EdgeInsets.fromLTRB(20, 60, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFF4CAF50),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.eco, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'CompostApp',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1B5E20),
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.notifications_outlined),
                        color: const Color(0xFF1B5E20),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Mes Organisations',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1B5E20),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Barre de recherche
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Recherche',
                        hintStyle: TextStyle(color: Colors.grey.shade400),
                        prefixIcon:
                            Icon(Icons.search, color: Colors.grey.shade400),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                      ),
                      onChanged: (value) => setState(() {}),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Liste des organisations
          organisationsAsync.when(
            data: (organisations) {
              final filtered = _searchController.text.isEmpty
                  ? organisations
                  : organisations
                      .where((o) => o.nom.toLowerCase().contains(
                            _searchController.text.toLowerCase(),
                          ))
                      .toList();

              if (filtered.isEmpty) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(48),
                      child: Column(
                        children: [
                          Icon(
                            Icons.business_outlined,
                            size: 64,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Aucune organisation',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: Colors.grey.shade600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Créez votre première organisation',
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
                    final org = filtered[index];
                    return _OrganisationCardWithCounts(
                      org: org,
                      getOrgIcon: _getOrgIcon,
                      getOrgColor: _getOrgColor,
                    );
                  },
                  childCount: filtered.length,
                ),
              );
            },
            loading: () => const SliverToBoxAdapter(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(48),
                  child: CircularProgressIndicator(),
                ),
              ),
            ),
            error: (error, _) => SliverToBoxAdapter(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(48),
                  child: Column(
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 48,
                        color: theme.colorScheme.error,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Erreur de chargement',
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                      TextButton(
                        onPressed: () => ref
                            .read(organisationNotifierProvider.notifier)
                            .refresh(),
                        child: const Text('Réessayer'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Nouvelle Org'),
      ),
    );
  }

  IconData _getOrgIcon(String? type) {
    switch (type?.toLowerCase()) {
      case 'association':
        return Icons.groups;
      case 'entreprise':
        return Icons.business;
      case 'syndic':
        return Icons.apartment;
      case 'collectif':
        return Icons.park;
      default:
        return Icons.spa;
    }
  }

  Color _getOrgColor(String? type) {
    switch (type?.toLowerCase()) {
      case 'association':
        return const Color(0xFF8BC34A);
      case 'entreprise':
        return const Color(0xFF795548);
      case 'syndic':
        return const Color(0xFF4CAF50);
      case 'collectif':
        return const Color(0xFFFFA000);
      default:
        return const Color(0xFF4CAF50);
    }
  }

  void _showCreateDialog(BuildContext context) {
    final nomController = TextEditingController();
    String? selectedType;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nouvelle Organisation'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nomController,
              decoration: const InputDecoration(
                labelText: 'Nom',
                hintText: 'Ex: Bio-Récolte',
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Type'),
              items: const [
                DropdownMenuItem(
                    value: 'association', child: Text('Association')),
                DropdownMenuItem(
                    value: 'entreprise', child: Text('Entreprise')),
                DropdownMenuItem(value: 'syndic', child: Text('Syndic')),
                DropdownMenuItem(value: 'collectif', child: Text('Collectif')),
              ],
              onChanged: (value) => selectedType = value,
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
              await ref.read(organisationNotifierProvider.notifier).create(
                    nom: nomController.text,
                    type: selectedType,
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

class _OrganisationCardWithCounts extends ConsumerWidget {
  final Organisation org;
  final IconData Function(String?) getOrgIcon;
  final Color Function(String?) getOrgColor;

  const _OrganisationCardWithCounts({
    required this.org,
    required this.getOrgIcon,
    required this.getOrgColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sitesCountAsync = ref.watch(sitesCountProvider(org.id));
    final membresCountAsync = ref.watch(membresCountProvider(org.id));

    return sitesCountAsync.when(
      data: (sitesCount) => membresCountAsync.when(
        data: (membresCount) => OrganisationCard(
          nom: org.nom,
          description: org.type ?? 'Organisation',
          sitesCount: sitesCount,
          membresCount: membresCount,
          icon: getOrgIcon(org.type),
          iconColor: getOrgColor(org.type),
          onTap: () {
            ref.read(selectedOrganisationProvider.notifier).state = org;
            context.push('/organisations/${org.id}');
          },
        ),
        loading: () => OrganisationCard(
          nom: org.nom,
          description: org.type ?? 'Organisation',
          sitesCount: sitesCount,
          membresCount: 0,
          icon: getOrgIcon(org.type),
          iconColor: getOrgColor(org.type),
          onTap: () {
            ref.read(selectedOrganisationProvider.notifier).state = org;
            context.push('/organisations/${org.id}');
          },
        ),
        error: (_, __) => OrganisationCard(
          nom: org.nom,
          description: org.type ?? 'Organisation',
          sitesCount: sitesCount,
          membresCount: 0,
          icon: getOrgIcon(org.type),
          iconColor: getOrgColor(org.type),
          onTap: () {
            ref.read(selectedOrganisationProvider.notifier).state = org;
            context.push('/organisations/${org.id}');
          },
        ),
      ),
      loading: () => OrganisationCard(
        nom: org.nom,
        description: org.type ?? 'Organisation',
        sitesCount: 0,
        membresCount: 0,
        icon: getOrgIcon(org.type),
        iconColor: getOrgColor(org.type),
        onTap: () {
          ref.read(selectedOrganisationProvider.notifier).state = org;
          context.push('/organisations/${org.id}');
        },
      ),
      error: (_, __) => OrganisationCard(
        nom: org.nom,
        description: org.type ?? 'Organisation',
        sitesCount: 0,
        membresCount: 0,
        icon: getOrgIcon(org.type),
        iconColor: getOrgColor(org.type),
        onTap: () {
          ref.read(selectedOrganisationProvider.notifier).state = org;
          context.push('/organisations/${org.id}');
        },
      ),
    );
  }
}
