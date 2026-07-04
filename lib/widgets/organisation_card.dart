import 'package:flutter/material.dart';

class OrganisationCard extends StatelessWidget {
  final String nom;
  final String? description;
  final int sitesCount;
  final int membresCount;
  final IconData? icon;
  final Color? iconColor;
  final VoidCallback? onTap;

  const OrganisationCard({
    super.key,
    required this.nom,
    this.description,
    required this.sitesCount,
    required this.membresCount,
    this.icon,
    this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Icône org
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color:
                      (iconColor ?? const Color(0xFF4CAF50)).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon ?? Icons.business,
                  color: iconColor ?? const Color(0xFF4CAF50),
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              // Contenu
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nom,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1B5E20),
                      ),
                    ),
                    if (description != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        description!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _InfoChip(
                          icon: Icons.location_on_outlined,
                          label: '$sitesCount Site${sitesCount > 1 ? 's' : ''}',
                        ),
                        const SizedBox(width: 12),
                        _InfoChip(
                          icon: Icons.people_outline,
                          label:
                              '$membresCount Membre${membresCount > 1 ? 's' : ''}',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Menu
              Icon(
                Icons.more_vert,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: const Color(0xFF4CAF50)),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF4CAF50),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
