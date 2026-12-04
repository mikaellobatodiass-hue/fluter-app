import 'package:flutter/material.dart';

import '../app/app_theme.dart';
import '../models/pet.dart';

class PetFormScreen extends StatefulWidget {
  final Pet? pet;
  const PetFormScreen({super.key, this.pet});
  @override
  State<PetFormScreen> createState() => _PetFormScreenState();
}

class _PetFormScreenState extends State<PetFormScreen> {
  final keyForm = GlobalKey<FormState>();
  late final TextEditingController nome, raca, idade, tutor, telefone, obs;
  String especie = 'Cachorro';
  @override
  void initState() {
    super.initState();
    final p = widget.pet;
    nome = TextEditingController(text: p?.nome ?? '');
    raca = TextEditingController(text: p?.raca ?? '');
    idade = TextEditingController(text: p?.idade ?? '');
    tutor = TextEditingController(text: p?.tutor ?? '');
    telefone = TextEditingController(text: p?.telefone ?? '');
    obs = TextEditingController(text: p?.observacoes ?? '');
    especie = p?.especie ?? 'Cachorro';
  }

  @override
  void dispose() {
    nome.dispose();
    raca.dispose();
    idade.dispose();
    tutor.dispose();
    telefone.dispose();
    obs.dispose();
    super.dispose();
  }

  Widget campo(
    String label,
    TextEditingController c, {
    bool obrigatorio = true,
    TextInputType tipo = TextInputType.text,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 13),
    child: TextFormField(
      controller: c,
      keyboardType: tipo,
      maxLines: label == 'Observações' ? 3 : 1,
      decoration: InputDecoration(labelText: label),
      validator: (v) => obrigatorio && (v == null || v.trim().isEmpty)
          ? 'Campo obrigatório'
          : null,
    ),
  );
  void salvar() {
    if (!keyForm.currentState!.validate()) return;
    if (telefone.text.replaceAll(RegExp(r'\D'), '').length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Informe um telefone válido.')),
      );
      return;
    }
    Navigator.pop(
      context,
      Pet(
        nome: nome.text.trim(),
        especie: especie,
        raca: raca.text.trim(),
        idade: idade.text.trim(),
        tutor: tutor.text.trim(),
        telefone: telefone.text.trim(),
        observacoes: obs.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final editando = widget.pet != null;
    return Scaffold(
      appBar: AppBar(title: Text(editando ? 'Editar animal' : 'Novo animal')),
      body: Form(
        key: keyForm,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Dados do animal',
              style: TextStyle(
                color: verde,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            campo('Nome do animal', nome),
            DropdownButtonFormField<String>(
              value: especie,
              decoration: const InputDecoration(labelText: 'Espécie'),
              items: const [
                'Cachorro',
                'Gato',
                'Outro',
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) {
                if (v != null) setState(() => especie = v);
              },
            ),
            const SizedBox(height: 13),
            campo('Raça', raca),
            campo('Idade', idade),
            const SizedBox(height: 5),
            const Text(
              'Dados do tutor',
              style: TextStyle(
                color: verde,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            campo('Nome do tutor', tutor),
            campo('Telefone / WhatsApp', telefone, tipo: TextInputType.phone),
            campo('Observações', obs, obrigatorio: false),
            const SizedBox(height: 8),
            SizedBox(
              height: 52,
              child: FilledButton.icon(
                onPressed: salvar,
                icon: const Icon(Icons.save_outlined),
                label: Text(
                  editando ? 'Salvar alterações' : 'Cadastrar animal',
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: verde,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
