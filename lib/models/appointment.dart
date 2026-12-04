import 'pet.dart';

class Appointment {
  Pet pet;
  String servico, data, horario, status;
  double valor;
  Appointment({
    required this.pet,
    required this.servico,
    required this.data,
    required this.horario,
    required this.status,
    required this.valor,
  });
}
