import 'package:flutter/material.dart';

import '../models/pet_service.dart';

const servicos = <PetService>[
  PetService(
    'Banho',
    'Higienização completa e secagem',
    45,
    Icons.shower_outlined,
  ),
  PetService('Tosa', 'Tosa higiênica ou na tesoura', 65, Icons.content_cut),
  PetService(
    'Banho e tosa',
    'Cuidado completo para seu pet',
    95,
    Icons.spa_outlined,
  ),
  PetService(
    'Hidratação',
    'Tratamento especial para os pelos',
    35,
    Icons.water_drop_outlined,
  ),
  PetService(
    'Corte de unhas',
    'Cuidado delicado das patinhas',
    20,
    Icons.pets_outlined,
  ),
];
