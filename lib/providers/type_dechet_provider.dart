import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/type_dechet.dart';
import '../repositories/type_dechet_repository.dart';

final typeDechetRepositoryProvider = Provider<TypeDechetRepository>((ref) {
  return TypeDechetRepository();
});

final typeDechetsProvider = FutureProvider<List<TypeDechet>>((ref) async {
  final repo = ref.watch(typeDechetRepositoryProvider);
  return await repo.getAll();
});
