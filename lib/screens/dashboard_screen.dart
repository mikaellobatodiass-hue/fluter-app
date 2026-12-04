import 'package:flutter/material.dart';

import '../app/app_theme.dart';
import '../models/appointment.dart';
import '../models/pet.dart';
import '../widgets/appointment_tile.dart';
import '../widgets/empty_state.dart';
import '../widgets/section_title.dart';

class DashboardScreen extends StatelessWidget {
  final List<Pet> pets;
  final List<Appointment> agenda;
  final ValueChanged<int> irPara;
  final VoidCallback novoPet;
  const DashboardScreen({
    super.key,
    required this.pets,
    required this.agenda,
    required this.irPara,
    required this.novoPet,
  });

  @override
  Widget build(BuildContext context) {
    final ativos = agenda.where((a) => a.status != 'Cancelado').length;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'PAWCARE  /  GESTÃO PET',
                    style: TextStyle(
                      color: dourado,
                      fontSize: 11,
                      letterSpacing: 1.8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'Olá, seja bem-vindo',
                    style: TextStyle(
                      color: verde,
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'Organize os cuidados com carinho.',
                    style: TextStyle(color: grafite.withOpacity(.6)),
                  ),
                ],
              ),
            ),
            const CircleAvatar(
              radius: 25,
              backgroundColor: verde,
              child: Icon(Icons.pets, color: dourado, size: 25),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: verde,
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.auto_awesome, color: dourado, size: 25),
              SizedBox(height: 15),
              Text(
                'Cuidado que transforma.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 7),
              Text(
                'Uma gestão simples e elegante para cada momento do seu pet.',
                style: TextStyle(color: Colors.white70, height: 1.4),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: _statCard(
                'Animais',
                '${pets.length}',
                Icons.pets_outlined,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _statCard(
                'Na agenda',
                '$ativos',
                Icons.event_available_outlined,
              ),
            ),
          ],
        ),
        const SizedBox(height: 25),
        sectionTitle('Acesso rápido', 'Explore o PawCare'),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 11,
          crossAxisSpacing: 11,
          childAspectRatio: 2.25,
          children: [
            _quickAction(Icons.pets_outlined, 'Animais', () => irPara(1)),
            _quickAction(Icons.spa_outlined, 'Serviços', () => irPara(2)),
            _quickAction(
              Icons.calendar_month_outlined,
              'Agendamentos',
              () => irPara(3),
            ),
            _quickAction(Icons.add_circle_outline, 'Novo animal', novoPet),
          ],
        ),
        const SizedBox(height: 25),
        sectionTitle('Próximos atendimentos', 'Compromissos cadastrados'),
        const SizedBox(height: 10),
        if (agenda.where((a) => a.status != 'Cancelado').isEmpty)
          const EmptyState(text: 'Nenhum atendimento agendado.')
        else
          ...agenda
              .where((a) => a.status != 'Cancelado')
              .take(3)
              .map((a) => AppointmentTile(item: a, onTap: () => irPara(3))),
      ],
    );
  }
}

Widget _statCard(String label, String value, IconData icon) => Container(
  padding: const EdgeInsets.all(17),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(17),
    border: Border.all(color: areia),
  ),
  child: Row(
    children: [
      Container(
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: fundo,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: verde, size: 21),
      ),
      const SizedBox(width: 10),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: verde,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: TextStyle(color: grafite.withOpacity(.6), fontSize: 12),
          ),
        ],
      ),
    ],
  ),
);

Widget _quickAction(IconData icon, String label, VoidCallback onTap) =>
    Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: areia),
          ),
          child: Row(
            children: [
              Icon(icon, color: dourado, size: 22),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: grafite,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
              const Icon(Icons.chevron_right, color: verde, size: 18),
            ],
          ),
        ),
      ),
    );
