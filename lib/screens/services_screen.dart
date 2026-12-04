import 'package:flutter/material.dart';

import '../app/app_theme.dart';
import '../data/pet_services.dart';
import '../models/pet_service.dart';

class ServicesScreen extends StatelessWidget {
  final ValueChanged<PetService> onSchedule;
  const ServicesScreen({super.key, required this.onSchedule});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const Text(
        'Nossos serviços',
        style: TextStyle(
          color: verde,
          fontSize: 25,
          fontWeight: FontWeight.w800,
        ),
      ),
      const SizedBox(height: 5),
      Text(
        'Cuidado especial em cada detalhe.',
        style: TextStyle(color: grafite.withOpacity(.6)),
      ),
      const SizedBox(height: 18),
      ...servicos.map(
        (s) => Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: areia),
          ),
          child: Row(
            children: [
              Container(
                width: 49,
                height: 49,
                decoration: BoxDecoration(
                  color: fundo,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(s.icon, color: verde, size: 25),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.nome,
                      style: const TextStyle(
                        color: verde,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      s.descricao,
                      style: TextStyle(
                        color: grafite.withOpacity(.6),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'R\$ ${s.preco.toStringAsFixed(2).replaceAll('.', ',')}',
                      style: const TextStyle(
                        color: dourado,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => onSchedule(s),
                icon: const Icon(Icons.add_circle, color: verde),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 8),
      Text(
        'Valores ilustrativos para a apresentação do projeto.',
        style: TextStyle(color: grafite.withOpacity(.5), fontSize: 11),
      ),
    ],
  );
}
