import 'package:flutter/material.dart';
import '../models/alerte.dart';

class AlerteCard extends StatelessWidget {
  final Alerte alerte;

  const AlerteCard({super.key, required this.alerte});

  Color _getSeverityColor(String severite) {
    switch (severite) {
      case 'CRITIQUE':
        return Colors.red;
      case 'WARNING':
        return Colors.orange;
      case 'INFO':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  IconData _getAlertIcon(String typeAlerte) {
    switch (typeAlerte) {
      case 'TROP_CHAUD':
        return Icons.local_fire_department;
      case 'TROP_SEC':
        return Icons.water_drop_outlined;
      case 'SANS_SUIVI':
        return Icons.timeline_outlined;
      case 'BAC_INACTIF':
        return Icons.delete_outline;
      case 'COMPOST_MATURE':
        return Icons.check_circle_outline;
      case 'GROS_DECHET':
        return Icons.warning_amber;
      default:
        return Icons.notifications_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final severityColor = _getSeverityColor(alerte.severite);

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: severityColor.withOpacity(0.3), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: severityColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                _getAlertIcon(alerte.typeAlerte),
                color: severityColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: severityColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          alerte.severite,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: severityColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        alerte.typeAlerte,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    alerte.message,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (alerte.compostNom != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      '${alerte.compostNom}${alerte.bacNom != null ? ' • ${alerte.bacNom}' : ''}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
