import 'package:flutter/material.dart';

import '../app/app_theme.dart';
import '../models/pet.dart';
import '../widgets/section_title.dart';

class PetDetailsScreen extends StatelessWidget {
  final Pet pet;
  final VoidCallback onEdit, onDelete, onSchedule;
  const PetDetailsScreen({
    super.key,
    required this.pet,
    required this.onEdit,
    required this.onDelete,
    required this.onSchedule,
  });
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Detalhes do animal')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: verde,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 38,
                backgroundColor: areia,
                child: Icon(Icons.pets, color: verde, size: 38),
              ),
              const SizedBox(height: 12),
              Text(
                pet.nome,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${pet.especie} • ${pet.raca}',
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        sectionTitle('Informações do pet', 'Dados cadastrados'),
        const SizedBox(height: 10),
        _detail('Idade', pet.idade, Icons.cake_outlined),
        _detail('Tutor', pet.tutor, Icons.person_outline),
        _detail('Telefone', pet.telefone, Icons.phone_outlined),
        _detail(
          'Observações',
          pet.observacoes.isEmpty ? 'Nenhuma observação.' : pet.observacoes,
          Icons.notes,
        ),
        const SizedBox(height: 22),
        FilledButton.icon(
          onPressed: onSchedule,
          icon: const Icon(Icons.calendar_month),
          label: const Text('Agendar serviço'),
          style: FilledButton.styleFrom(
            backgroundColor: verde,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(14),
          ),
        ),
        const SizedBox(height: 9),
        OutlinedButton.icon(
          onPressed: onEdit,
          icon: const Icon(Icons.edit_outlined),
          label: const Text('Editar cadastro'),
          style: OutlinedButton.styleFrom(
            foregroundColor: verde,
            padding: const EdgeInsets.all(14),
          ),
        ),
        const SizedBox(height: 9),
        TextButton.icon(
          onPressed: () => showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Excluir animal?'),
              content: Text(
                'Deseja realmente excluir ${pet.nome}? Os agendamentos dele também serão removidos.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Voltar'),
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.pop(context);
                    onDelete();
                  },
                  style: FilledButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text('Excluir'),
                ),
              ],
            ),
          ),
          icon: const Icon(Icons.delete_outline, color: Colors.red),
          label: const Text(
            'Excluir cadastro',
            style: TextStyle(color: Colors.red),
          ),
        ),
      ],
    ),
  );
}

Widget _detail(String label, String value, IconData icon) => Container(
  margin: const EdgeInsets.only(bottom: 9),
  padding: const EdgeInsets.all(14),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(14),
    border: Border.all(color: areia),
  ),
  child: Row(
    children: [
      Icon(icon, color: dourado),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(color: grafite.withOpacity(.55), fontSize: 12),
            ),
            const SizedBox(height: 3),
            Text(
              value,
              style: const TextStyle(
                color: grafite,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    ],
  ),
);
