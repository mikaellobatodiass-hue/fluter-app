import 'package:flutter/material.dart';

import '../app/app_theme.dart';
import '../models/appointment.dart';

class AppointmentTile extends StatelessWidget {
  final Appointment item;
  final VoidCallback? onTap;
  const AppointmentTile({super.key, required this.item, this.onTap});
  @override
  Widget build(BuildContext context) {
    final cancelado = item.status == 'Cancelado';
    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: areia,
        child: Icon(Icons.event, color: verde),
      ),
      title: Text(
        item.pet.nome,
        style: const TextStyle(color: verde, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        '${item.servico} • ${item.data} às ${item.horario}\nTutor: ${item.pet.tutor}',
      ),
      isThreeLine: true,
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            'R\$ ${item.valor.toStringAsFixed(2).replaceAll('.', ',')}',
            style: const TextStyle(color: verde, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            item.status,
            style: TextStyle(
              fontSize: 11,
              color: cancelado
                  ? Colors.red
                  : item.status == 'Pendente'
                  ? Colors.orange.shade800
                  : Colors.green.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
