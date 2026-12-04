import 'package:flutter/material.dart';

import '../app/app_theme.dart';
import '../models/pet.dart';
import '../widgets/empty_state.dart';

class PetsScreen extends StatefulWidget {
  final List<Pet> pets;
  final VoidCallback onAdd;
  final ValueChanged<Pet> onDetails;
  const PetsScreen({
    super.key,
    required this.pets,
    required this.onAdd,
    required this.onDetails,
  });
  @override
  State<PetsScreen> createState() => _PetsScreenState();
}

class _PetsScreenState extends State<PetsScreen> {
  String busca = 'Todos';
  String termo = '';
  @override
  Widget build(BuildContext context) {
    final lista = widget.pets
        .where(
          (p) =>
              (busca == 'Todos' || p.especie == busca) &&
              p.nome.toLowerCase().contains(termo.toLowerCase()),
        )
        .toList();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Nossos animais',
                style: TextStyle(
                  color: verde,
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Cadastre e acompanhe cada pet.',
                style: TextStyle(color: grafite.withOpacity(.6)),
              ),
              const SizedBox(height: 15),
              TextField(
                onChanged: (v) => setState(() => termo = v),
                decoration: const InputDecoration(
                  hintText: 'Buscar pelo nome...',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: ['Todos', 'Cachorro', 'Gato', 'Outro']
                    .map(
                      (f) => ChoiceChip(
                        label: Text(f),
                        selected: busca == f,
                        selectedColor: areia,
                        onSelected: (_) => setState(() => busca = f),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
        Expanded(
          child: lista.isEmpty
              ? const EmptyState(text: 'Nenhum animal encontrado.')
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 90),
                  itemCount: lista.length,
                  itemBuilder: (_, i) {
                    final pet = lista[i];
                    return Card(
                      color: Colors.white,
                      elevation: 0,
                      margin: const EdgeInsets.only(bottom: 11),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(17),
                        side: const BorderSide(color: areia),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        leading: CircleAvatar(
                          radius: 25,
                          backgroundColor: areia,
                          child: Icon(
                            pet.especie == 'Gato'
                                ? Icons.cruelty_free
                                : Icons.pets,
                            color: verde,
                          ),
                        ),
                        title: Text(
                          pet.nome,
                          style: const TextStyle(
                            color: verde,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          '${pet.especie} • ${pet.raca}\nTutor: ${pet.tutor}',
                        ),
                        isThreeLine: true,
                        trailing: const Icon(
                          Icons.chevron_right,
                          color: dourado,
                        ),
                        onTap: () => widget.onDetails(pet),
                      ),
                    );
                  },
                ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: widget.onAdd,
              icon: const Icon(Icons.add),
              label: const Text('Cadastrar novo animal'),
              style: FilledButton.styleFrom(
                backgroundColor: verde,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
