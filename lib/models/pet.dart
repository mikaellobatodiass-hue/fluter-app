class Pet {
  String nome, especie, raca, idade, tutor, telefone, observacoes;
  Pet({
    required this.nome,
    required this.especie,
    required this.raca,
    required this.idade,
    required this.tutor,
    required this.telefone,
    this.observacoes = '',
  });
}
