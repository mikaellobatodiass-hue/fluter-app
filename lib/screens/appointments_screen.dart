import 'package:flutter/material.dart';

import '../app/app_theme.dart';
import '../data/pet_services.dart';
import '../models/appointment.dart';
import '../models/pet.dart';
import '../widgets/appointment_tile.dart';
import '../widgets/empty_state.dart';

class AppointmentsScreen extends StatelessWidget {
  final List<Appointment> agenda;
  final VoidCallback onAdd;
  final ValueChanged<Appointment> onEdit, onCancel;
  const AppointmentsScreen({
    super.key,
    required this.agenda,
    required this.onAdd,
    required this.onEdit,
    required this.onCancel,
  });
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
        child: Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Agendamentos',
                    style: TextStyle(
                      color: verde,
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text('Gerencie os próximos atendimentos.'),
                ],
              ),
            ),
            IconButton.filled(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              style: IconButton.styleFrom(
                backgroundColor: verde,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
      Expanded(
        child: agenda.isEmpty
            ? const EmptyState(text: 'Nenhum agendamento cadastrado.')
            : ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                itemCount: agenda.length,
                itemBuilder: (_, i) {
                  final a = agenda[i];
                  return Card(
                    color: Colors.white,
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 11),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(color: areia),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(13),
                      child: Column(
                        children: [
                          AppointmentTile(item: a),
                          const Divider(color: areia),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                onPressed: a.status == 'Cancelado'
                                    ? null
                                    : () => onEdit(a),
                                child: const Text('Editar'),
                              ),
                              TextButton(
                                onPressed: a.status == 'Cancelado'
                                    ? null
                                    : () => showDialog(
                                        context: context,
                                        builder: (_) => AlertDialog(
                                          title: const Text(
                                            'Cancelar agendamento?',
                                          ),
                                          content: Text(
                                            'Deseja cancelar o atendimento de ${a.pet.nome}?',
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(context),
                                              child: const Text('Voltar'),
                                            ),
                                            FilledButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                                onCancel(a);
                                              },
                                              style: FilledButton.styleFrom(
                                                backgroundColor: Colors.red,
                                              ),
                                              child: const Text('Cancelar'),
                                            ),
                                          ],
                                        ),
                                      ),
                                child: const Text(
                                  'Cancelar',
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    ],
  );
}

class AppointmentFormScreen extends StatefulWidget {
  final List<Pet> pets;
  final Pet? petInicial;
  final String? servicoInicial;
  final Appointment? existente;
  const AppointmentFormScreen({
    super.key,
    required this.pets,
    this.petInicial,
    this.servicoInicial,
    this.existente,
  });
  @override
  State<AppointmentFormScreen> createState() => _AppointmentFormScreenState();
}

class _AppointmentFormScreenState extends State<AppointmentFormScreen> {
  final formKey = GlobalKey<FormState>();
  late Pet pet;
  late String servico, data, horario;
  @override
  void initState() {
    super.initState();
    pet = widget.existente?.pet ?? widget.petInicial ?? widget.pets.first;
    servico =
        widget.existente?.servico ??
        widget.servicoInicial ??
        servicos.first.nome;
    data = widget.existente?.data ?? '07/11/2026';
    horario = widget.existente?.horario ?? '09:00';
  }

  Future<void> escolherData() async {
    final agora = DateTime.now();
    final inicial = widget.existente == null ? agora : _parseDate(data);
    final d = await showDatePicker(
      context: context,
      initialDate: inicial.isBefore(DateTime(2020)) ? agora : inicial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
      builder: (context, child) => Theme(
        data: Theme.of(context)
            .copyWith(colorScheme: ColorScheme.fromSeed(seedColor: verde)),
        child: child!,
      ),
    );
    if (d != null)
      setState(
        () => data =
            '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}',
      );
  }

  DateTime _parseDate(String s) {
    final p = s.split('/');
    if (p.length != 3) return DateTime.now();
    return DateTime(int.parse(p[2]), int.parse(p[1]), int.parse(p[0]));
  }

  Future<void> escolherHorario() async {
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: int.parse(horario.split(':')[0]),
        minute: int.parse(horario.split(':')[1]),
      ),
    );
    if (t != null)
      setState(
        () => horario =
            '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}',
      );
  }

  @override
  Widget build(BuildContext context) {
    final existente = widget.existente != null;
    final selecionado = servicos.firstWhere((s) => s.nome == servico);
    return Scaffold(
      appBar: AppBar(
        title: Text(existente ? 'Editar agendamento' : 'Novo agendamento'),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Dados do atendimento',
              style: TextStyle(
                color: verde,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<Pet>(
              value: pet,
              decoration: const InputDecoration(labelText: 'Animal'),
              items: widget.pets
                  .map(
                    (p) => DropdownMenuItem(
                      value: p,
                      child: Text('${p.nome} • ${p.tutor}'),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => pet = v);
              },
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              value: servico,
              decoration: const InputDecoration(labelText: 'Serviço'),
              items: servicos
                  .map(
                    (s) => DropdownMenuItem(
                      value: s.nome,
                      child: Text(
                        '${s.nome} — R\$ ${s.preco.toStringAsFixed(2).replaceAll('.', ',')}',
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => servico = v);
              },
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: escolherData,
              icon: const Icon(Icons.calendar_today),
              label: Text('Data: $data'),
              style: OutlinedButton.styleFrom(
                foregroundColor: verde,
                padding: const EdgeInsets.all(14),
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: escolherHorario,
              icon: const Icon(Icons.access_time),
              label: Text('Horário: $horario'),
              style: OutlinedButton.styleFrom(
                foregroundColor: verde,
                padding: const EdgeInsets.all(14),
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: areia,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Valor do serviço',
                    style: TextStyle(color: verde, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    'R\$ ${selecionado.preco.toStringAsFixed(2).replaceAll('.', ',')}',
                    style: const TextStyle(
                      color: verde,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              height: 52,
              child: FilledButton.icon(
                onPressed: () {
                  if (!formKey.currentState!.validate()) return;
                  Navigator.pop(
                    context,
                    Appointment(
                      pet: pet,
                      servico: servico,
                      data: data,
                      horario: horario,
                      status: 'Confirmado',
                      valor: selecionado.preco,
                    ),
                  );
                },
                icon: const Icon(Icons.check),
                label: Text(
                  existente ? 'Salvar alterações' : 'Confirmar agendamento',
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
