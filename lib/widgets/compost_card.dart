import 'package:flutter/material.dart';

class CompostCard extends StatelessWidget {
  final String nom;
  final String? description;
  final int? maturation;
  final String? joursRestants;
  final double? temperature;
  final double? humidite;
  final double? volume;
  final VoidCallback? onTap;
  final VoidCallback? onAddDechet;

  const CompostCard({
    super.key,
    required this.nom,
    this.description,
    this.maturation,
    this.joursRestants,
    this.temperature,
    this.humidite,
    this.volume,
    this.onTap,
    this.onAddDechet,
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
              // Cercle de maturation
              if (maturation != null) ...[
                _MaturationRing(
                  percentage: maturation!,
                  size: 60,
                ),
                const SizedBox(width: 16),
              ],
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
                      ),
                    ],
                    if (joursRestants != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        joursRestants!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: const Color(0xFF4CAF50),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              // Métriques
              if (temperature != null || humidite != null) ...[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (temperature != null)
                      _MetricBadge(
                        icon: Icons.thermostat,
                        value: '${temperature!.toStringAsFixed(0)}°C',
                        color: temperature! > 40 ? Colors.red : Colors.orange,
                      ),
                    if (humidite != null) ...[
                      const SizedBox(height: 4),
                      _MetricBadge(
                        icon: Icons.water_drop,
                        value: '${humidite!.toStringAsFixed(0)}%',
                        color: Colors.blue,
                      ),
                    ],
                    if (volume != null) ...[
                      const SizedBox(height: 4),
                      _MetricBadge(
                        icon: Icons.square_foot,
                        value: '${volume!.toStringAsFixed(1)} m²',
                        color: const Color(0xFF4CAF50),
                      ),
                    ],
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MaturationRing extends StatelessWidget {
  final int percentage;
  final double size;

  const _MaturationRing({required this.percentage, required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: percentage / 100,
            strokeWidth: 6,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(
              percentage >= 80
                  ? const Color(0xFF4CAF50)
                  : percentage >= 50
                      ? const Color(0xFFFFA000)
                      : const Color(0xFFFF5722),
            ),
          ),
          Center(
            child: Text(
              '$percentage%',
              style: TextStyle(
                fontSize: size * 0.25,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1B5E20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricBadge extends StatelessWidget {
  final IconData icon;
  final String value;
  final Color color;

  const _MetricBadge({
    required this.icon,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
      ],
    );
  }
}
