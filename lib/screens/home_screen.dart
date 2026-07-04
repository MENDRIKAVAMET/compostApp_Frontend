import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../providers/auth_provider.dart';
import '../providers/stats_provider.dart';
import '../providers/organisation_provider.dart';
import '../models/organisation.dart';
import '../widgets/alerte_card.dart';
import '../widgets/organisation_card.dart';
import '../widgets/create_organisation_dialog.dart'; // ← AJOUTÉ
import 'stats/stats_screen.dart';
import 'notifications/notifications_screen.dart';
import 'profile/profile_screen.dart';
import 'journal/journal_screen.dart';
import 'conseils/conseils_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider).valueOrNull;
    final alertesAsync = ref.watch(alertesProvider);
    final theme = Theme.of(context);

    final pages = [
      _buildDashboard(context, user, alertesAsync),
      _buildJournal(context),
      _buildStats(context),
      _buildConseils(context),
      _buildParametres(context),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF4CAF50),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home_outlined, 'Accueil', 0),
                _buildNavItem(Icons.calendar_today_outlined, 'Journal', 1),
                _buildNavItem(Icons.bar_chart_outlined, 'Stats', 2),
                _buildNavItem(Icons.lightbulb_outline, 'Conseils', 3),
                _buildNavItem(Icons.settings_outlined, 'Paramètres', 4),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton.extended(
              onPressed: () => _showNouveauBottomSheet(context),
              icon: const Icon(Icons.add),
              label: const Text('Nouveau'),
            )
          : null,
    );
  }

  /// ── Bottom Sheet "Nouveau" ─────────────────────────────────────────
  void _showNouveauBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Créer un nouveau',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1B5E20),
                      ),
                ),
                const SizedBox(height: 16),
                _buildNouveauOption(
                  icon: Icons.business,
                  label: 'Organisation',
                  description: 'Créer une nouvelle organisation',
                  onTap: () {
                    Navigator.pop(context);
                    showDialog(
                      context: context,
                      builder: (_) => const CreateOrganisationDialog(),
                    );
                  },
                ),
                const SizedBox(height: 12),
                _buildNouveauOption(
                  icon: Icons.location_on,
                  label: 'Site de compostage',
                  description: 'Ajouter un site à une organisation',
                  onTap: () {
                    Navigator.pop(context);
                    // TODO: Navigation vers création de site
                  },
                ),
                const SizedBox(height: 12),
                _buildNouveauOption(
                  icon: Icons.delete_outline,
                  label: 'Déchet',
                  description: 'Enregistrer un nouveau déchet',
                  onTap: () {
                    Navigator.pop(context);
                    // TODO: Navigation vers ajout de déchet
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNouveauOption({
    required IconData icon,
    required String label,
    required String description,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFC8E6C9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: const Color(0xFF4CAF50)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    description,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () => setState(() => _selectedIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.white : Colors.white.withOpacity(0.6),
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.6),
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboard(
    BuildContext context,
    user,
    AsyncValue alertesAsync,
  ) {
    final theme = Theme.of(context);

    return CustomScrollView(
      slivers: [
        // Header vert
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
                      child: const Icon(
                        Icons.eco,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'CompostApp',
                      style: GoogleFonts.inter(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1B5E20),
                      ),
                    ),
                    const Spacer(),
                    // ✅ BOUTON NOTIFICATIONS AVEC NAVIGATION
                    Stack(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.notifications_outlined),
                          color: const Color(0xFF1B5E20),
                          onPressed: () => context.push('/notifications'),
                        ),
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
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
                    decoration: InputDecoration(
                      hintText: 'Recherche',
                      hintStyle: TextStyle(
                        color: Colors.grey.shade400,
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: Colors.grey.shade400,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // ← RÉSUMÉ ORGANISATION AVEC VRAIS COUNTS
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Consumer(
              builder: (context, ref, child) {
                final orgsAsync = ref.watch(organisationsProvider);
                return orgsAsync.when(
                  data: (orgs) {
                    if (orgs.isEmpty) {
                      return OrganisationCard(
                        nom: 'Voir toutes les organisations',
                        description: 'Créez votre première organisation',
                        sitesCount: 0,
                        membresCount: 0,
                        icon: Icons.business,
                        iconColor: const Color(0xFF4CAF50),
                        onTap: () => context.push('/organisations'),
                      );
                    }
                    // Affiche la première org avec vrais counts
                    final org = orgs.first;
                    return _HomeOrgCard(org: org);
                  },
                  loading: () => OrganisationCard(
                    nom: 'Chargement...',
                    description: '...',
                    sitesCount: 0,
                    membresCount: 0,
                    icon: Icons.business,
                    iconColor: const Color(0xFF4CAF50),
                    onTap: () => context.push('/organisations'),
                  ),
                  error: (_, __) => OrganisationCard(
                    nom: 'Erreur',
                    description: 'Impossible de charger',
                    sitesCount: 0,
                    membresCount: 0,
                    icon: Icons.error,
                    iconColor: Colors.red,
                    onTap: () => context.push('/organisations'),
                  ),
                );
              },
            ),
          ),
        ),

        // Section Alertes
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Alertes',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1B5E20),
                  ),
                ),
                TextButton(
                  onPressed: () => context.push('/notifications'),
                  child: const Text('Voir tout'),
                ),
              ],
            ),
          ),
        ),

        // Alertes réelles depuis l'API
        alertesAsync.when(
          data: (alertes) {
            if (alertes.isEmpty) {
              return const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(
                    child: Text(
                      'Aucune alerte ! 🎉',
                      style: TextStyle(color: Color(0xFF4CAF50)),
                    ),
                  ),
                ),
              );
            }
            final sorted = [...alertes]..sort((a, b) {
                final order = {'CRITIQUE': 0, 'WARNING': 1, 'INFO': 2};
                return (order[a.severite] ?? 3)
                    .compareTo(order[b.severite] ?? 3);
              });
            return SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => AlerteCard(alerte: sorted[index]),
                childCount: sorted.length > 3 ? 3 : sorted.length,
              ),
            );
          },
          loading: () => const SliverToBoxAdapter(
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (_, __) => SliverToBoxAdapter(
            child: Center(
              child: TextButton(
                onPressed: () => ref.refresh(alertesProvider),
                child: const Text('Réessayer'),
              ),
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
    );
  }

  Widget _buildJournal(BuildContext context) => const JournalScreen();
  Widget _buildStats(BuildContext context) => const StatsScreen();
  Widget _buildConseils(BuildContext context) => const ConseilsScreen();
  Widget _buildParametres(BuildContext context) => const ProfileScreen();
}

// ← NOUVEAU WIDGET : Carte org avec vrais counts
class _HomeOrgCard extends ConsumerWidget {
  final Organisation org;

  const _HomeOrgCard({required this.org});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sitesCountAsync = ref.watch(sitesCountProvider(org.id));
    final membresCountAsync = ref.watch(membresCountProvider(org.id));

    return sitesCountAsync.when(
      data: (sitesCount) => membresCountAsync.when(
        data: (membresCount) => OrganisationCard(
          nom: org.nom,
          description:
              '${org.type ?? 'Organisation'} • ${sitesCount > 1 ? '$sitesCount sites' : '$sitesCount site'}',
          sitesCount: sitesCount,
          membresCount: membresCount,
          icon: Icons.business,
          iconColor: const Color(0xFF4CAF50),
          onTap: () {
            ref.read(selectedOrganisationProvider.notifier).state = org;
            context.push('/organisations/${org.id}');
          },
        ),
        loading: () => OrganisationCard(
          nom: org.nom,
          description: 'Chargement membres...',
          sitesCount: sitesCount,
          membresCount: 0,
          icon: Icons.business,
          iconColor: const Color(0xFF4CAF50),
          onTap: () => context.push('/organisations'),
        ),
        error: (_, __) => OrganisationCard(
          nom: org.nom,
          description: 'Erreur membres',
          sitesCount: sitesCount,
          membresCount: 0,
          icon: Icons.business,
          iconColor: const Color(0xFF4CAF50),
          onTap: () => context.push('/organisations'),
        ),
      ),
      loading: () => OrganisationCard(
        nom: org.nom,
        description: 'Chargement sites...',
        sitesCount: 0,
        membresCount: 0,
        icon: Icons.business,
        iconColor: const Color(0xFF4CAF50),
        onTap: () => context.push('/organisations'),
      ),
      error: (_, __) => OrganisationCard(
        nom: org.nom,
        description: 'Erreur sites',
        sitesCount: 0,
        membresCount: 0,
        icon: Icons.business,
        iconColor: const Color(0xFF4CAF50),
        onTap: () => context.push('/organisations'),
      ),
    );
  }
}
