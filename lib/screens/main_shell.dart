import 'package:flutter/material.dart';

import '../app/app_theme.dart';
import '../models/appointment.dart';
import '../models/pet.dart';
import 'appointments_screen.dart';
import 'dashboard_screen.dart';
import 'pet_details_screen.dart';
import 'pet_form_screen.dart';
import 'pets_screen.dart';
import 'services_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int aba = 0;
  late final List<Pet> pets = [
    Pet(
      nome: 'Thor',
      especie: 'Cachorro',
      raca: 'Golden Retriever',
      idade: '3 anos',
      tutor: 'Mariana Costa',
      telefone: '(34) 99999-1111',
      observacoes: 'Muito dócil. Gosta de brincar.',
    ),
    Pet(
      nome: 'Luna',
      especie: 'Gato',
      raca: 'Persa',
      idade: '2 anos',
      tutor: 'Rafael Mendes',
      telefone: '(34) 98888-2222',
      observacoes: 'Sensível a barulhos altos.',
    ),
    Pet(
      nome: 'Mel',
      especie: 'Cachorro',
      raca: 'Shih-tzu',
      idade: '5 anos',
      tutor: 'Camila Alves',
      telefone: '(34) 97777-3333',
    ),
  ];
  late final List<Appointment> agenda = [
    Appointment(
      pet: pets[0],
      servico: 'Banho e tosa',
      data: '07/11/2026',
      horario: '10:00',
      status: 'Confirmado',
      valor: 95,
    ),
    Appointment(
      pet: pets[1],
      servico: 'Hidratação',
      data: '07/11/2026',
      horario: '14:30',
      status: 'Pendente',
      valor: 35,
    ),
  ];

  void abrirFormulario({Pet? pet}) async {
    final resultado = await Navigator.push<Pet>(
      context,
      MaterialPageRoute(builder: (_) => PetFormScreen(pet: pet)),
    );
    if (resultado != null) {
      setState(() {
        if (pet == null) {
          pets.add(resultado);
        } else {
          final i = pets.indexOf(pet);
          if (i >= 0) pets[i] = resultado;
          for (final a in agenda) {
            if (identical(a.pet, pet)) a.pet = resultado;
          }
        }
      });
    }
  }

  void abrirDetalhes(Pet pet) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PetDetailsScreen(
          pet: pet,
          onEdit: () {
            Navigator.pop(context);
            abrirFormulario(pet: pet);
          },
          onDelete: () {
            setState(() {
              pets.remove(pet);
              agenda.removeWhere((a) => identical(a.pet, pet));
            });
            Navigator.pop(context);
          },
          onSchedule: () {
            Navigator.pop(context);
            setState(() => aba = 3);
            _novoAgendamento(pet);
          },
        ),
      ),
    );
  }

  Future<void> _novoAgendamento([Pet? pet, String? servicoInicial]) async {
    if (pets.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cadastre um animal antes de agendar.')),
      );
      setState(() => aba = 1);
      return;
    }
    final novo = await Navigator.push<Appointment>(
      context,
      MaterialPageRoute(
        builder: (_) => AppointmentFormScreen(
          pets: pets,
          petInicial: pet,
          servicoInicial: servicoInicial,
        ),
      ),
    );
    if (novo != null) setState(() => agenda.add(novo));
  }

  Future<void> _editarAgendamento(Appointment item) async {
    final atualizado = await Navigator.push<Appointment>(
      context,
      MaterialPageRoute(
        builder: (_) => AppointmentFormScreen(pets: pets, existente: item),
      ),
    );
    if (atualizado != null)
      setState(() {
        final i = agenda.indexOf(item);
        if (i >= 0) agenda[i] = atualizado;
      });
  }

  @override
  Widget build(BuildContext context) {
    final paginas = [
      DashboardScreen(
        pets: pets,
        agenda: agenda,
        irPara: (i) => setState(() => aba = i),
        novoPet: () {
          setState(() => aba = 1);
          abrirFormulario();
        },
      ),
      PetsScreen(
        pets: pets,
        onAdd: () => abrirFormulario(),
        onDetails: abrirDetalhes,
      ),
      ServicesScreen(
        onSchedule: (s) {
          if (pets.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Cadastre um pet antes de agendar.'),
              ),
            );
            setState(() => aba = 1);
          } else {
            _novoAgendamento(null, s.nome);
          }
        },
      ),
      AppointmentsScreen(
        agenda: agenda,
        onAdd: () => _novoAgendamento(),
        onEdit: _editarAgendamento,
        onCancel: (a) {
          setState(() => a.status = 'Cancelado');
        },
      ),
    ];
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: aba, children: paginas),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: aba,
        onDestinationSelected: (i) => setState(() => aba = i),
        backgroundColor: Colors.white,
        indicatorColor: areia,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.pets_outlined),
            label: 'Animais',
          ),
          NavigationDestination(
            icon: Icon(Icons.spa_outlined),
            label: 'Serviços',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            label: 'Agenda',
          ),
        ],
      ),
    );
  }
}
