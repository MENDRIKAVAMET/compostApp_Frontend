import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/compost.dart';
import '../models/type_dechet.dart';
import '../providers/dechet_provider.dart';
import '../providers/type_dechet_provider.dart';

class AddDechetSheet extends ConsumerStatefulWidget {
  final Compost compost;

  const AddDechetSheet({super.key, required this.compost});

  @override
  ConsumerState<AddDechetSheet> createState() => _AddDechetSheetState();
}

class _AddDechetSheetState extends ConsumerState<AddDechetSheet> {
  final _quantiteController = TextEditingController();
  String? _selectedTypeDechetId;
  String _unite = 'kg';
  final _commentaireController = TextEditingController();

  @override
  void dispose() {
    _quantiteController.dispose();
    _commentaireController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final typesAsync = ref.watch(typeDechetsProvider);
    final theme = Theme.of(context);

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        left: 24,
        right: 24,
        top: 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle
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
          const SizedBox(height: 24),

          // Titre
          Text(
            'Ajouter un déchet',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1B5E20),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Compost: ${widget.compost.nom}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),

          // Type de déchet
          typesAsync.when(
            data: (types) => DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Type de déchet *',
                border: OutlineInputBorder(),
              ),
              value: _selectedTypeDechetId,
              items: types.map((type) {
                return DropdownMenuItem(
                  value: type.id,
                  child: Row(
                    children: [
                      Icon(
                        type.compostable ? Icons.eco : Icons.block,
                        color: type.compostable ? Colors.green : Colors.red,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(type.nom),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (value) =>
                  setState(() => _selectedTypeDechetId = value),
              validator: (value) => value == null ? 'Champ requis' : null,
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, __) => const Text('Erreur de chargement des types'),
          ),
          const SizedBox(height: 16),

          // Quantité + Unité
          Row(
            children: [
              Expanded(
                flex: 2,
                child: TextField(
                  controller: _quantiteController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Quantité *',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: 'Unité',
                    border: OutlineInputBorder(),
                  ),
                  value: _unite,
                  items: const [
                    DropdownMenuItem(value: 'kg', child: Text('kg')),
                    DropdownMenuItem(value: 'g', child: Text('g')),
                    DropdownMenuItem(value: 'L', child: Text('L')),
                    DropdownMenuItem(value: 'unité', child: Text('unité')),
                  ],
                  onChanged: (value) => setState(() => _unite = value!),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Commentaire
          TextField(
            controller: _commentaireController,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Commentaire (optionnel)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),

          // Bouton
          SizedBox(
            width: double.infinity,
            height: 50,
            child: FilledButton(
              onPressed: _selectedTypeDechetId == null ||
                      _quantiteController.text.isEmpty
                  ? null
                  : _submit,
              child: const Text(
                'Ajouter',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    final quantite =
        double.tryParse(_quantiteController.text.replaceAll(',', '.'));
    if (quantite == null || quantite <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Quantité invalide')),
      );
      return;
    }

    await ref.read(dechetNotifierProvider.notifier).addDechet(
          compostId: widget.compost.id,
          typeDechetId: _selectedTypeDechetId!,
          quantite: quantite,
          unite: _unite,
          commentaire: _commentaireController.text.isEmpty
              ? null
              : _commentaireController.text,
        );

    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Déchet ajouté avec succès !'),
          backgroundColor: Color(0xFF4CAF50),
        ),
      );
    }
  }
}
