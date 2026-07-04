import 'package:flutter/material.dart';

class ConseilsScreen extends StatelessWidget {
  const ConseilsScreen({super.key});

  final List<Map<String, dynamic>> _conseils = const [
    {
      'icon': Icons.thermostat,
      'title': 'Température idéale',
      'description':
          'Maintenez la température entre 55°C et 65°C pour une décomposition optimale.',
      'color': Colors.orange,
    },
    {
      'icon': Icons.water_drop,
      'title': 'Humidité',
      'description':
          'L\'humidité doit être comparable à une éponge essorée. Trop sec = ralentissement, trop humide = odeurs.',
      'color': Colors.blue,
    },
    {
      'icon': Icons.balance,
      'title': 'Ratio C/N',
      'description':
          'Viser un ratio Carbone/Azote de 30:1. Matières vertes (N) + matières brunes (C).',
      'color': Colors.brown,
    },
    {
      'icon': Icons.refresh,
      'title': 'Aération',
      'description':
          'Retournez le compost toutes les 2-3 semaines pour apporter de l\'oxygène.',
      'color': Colors.green,
    },
    {
      'icon': Icons.block,
      'title': 'À éviter',
      'description':
          'Ne mettez pas : viande, poisson, produits laitiers, huiles, excréments d\'animaux carnivores.',
      'color': Colors.red,
    },
    {
      'icon': Icons.schedule,
      'title': 'Temps de maturation',
      'description':
          'Un compost bien géré est prêt en 2-6 mois selon la méthode et les saisons.',
      'color': Colors.purple,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Header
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
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Conseils & Astuces',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1B5E20),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Pour un compostage réussi',
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Liste des conseils
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final conseil = _conseils[index];
                return _ConseilCard(
                  icon: conseil['icon'],
                  title: conseil['title'],
                  description: conseil['description'],
                  color: conseil['color'],
                );
              },
              childCount: _conseils.length,
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}

class _ConseilCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const _ConseilCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1B5E20),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
