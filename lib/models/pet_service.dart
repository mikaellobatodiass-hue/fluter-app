import 'package:flutter/material.dart';

class PetService {
  final String nome, descricao;
  final double preco;
  final IconData icon;
  const PetService(this.nome, this.descricao, this.preco, this.icon);
}
