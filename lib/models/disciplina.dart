class Disciplina {
  int? id;
  String titulo;
  String sigla;
  int creditos;
  int aulas;

  Disciplina({
    this.id,
    required this.titulo,
    required this.sigla,
    required this.creditos,
    required this.aulas,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'sigla': sigla,
      'creditos': creditos,
      'aulas': aulas,
    };
  }

  factory Disciplina.fromMap(Map<String, dynamic> map) {
    return Disciplina(
      id: map['id'],
      titulo: map['titulo'],
      sigla: map['sigla'],
      creditos: map['creditos'],
      aulas: map['aulas'],
    );
  }

  Disciplina copyWith({
    int? id,
    String? titulo,
    String? sigla,
    int? creditos,
    int? aulas,
  }) {
    return Disciplina(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      sigla: sigla ?? this.sigla,
      creditos: creditos ?? this.creditos,
      aulas: aulas ?? this.aulas,
    );
  }
}
