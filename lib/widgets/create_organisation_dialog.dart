import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/organisation_provider.dart';

class CreateOrganisationDialog extends ConsumerStatefulWidget {
  const CreateOrganisationDialog({super.key});

  @override
  ConsumerState<CreateOrganisationDialog> createState() =>
      _CreateOrganisationDialogState();
}

class _CreateOrganisationDialogState
    extends ConsumerState<CreateOrganisationDialog> {
  final nomController = TextEditingController();
  String? selectedType;

  @override
  void dispose() {
    nomController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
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
              DropdownMenuItem(value: 'entreprise', child: Text('Entreprise')),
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
    );
  }
}
