class Falta {
  int? id;
  DateTime data;
  int periodosFaltados;
  int disciplinaID;

  Falta({
    this.id,
    required this.data,
    required this.periodosFaltados,
    required this.disciplinaID,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'data': data.toIso8601String(),
      'periodosFaltados': periodosFaltados,
      'disciplinaID': disciplinaID,
    };
  }

  factory Falta.fromMap(Map<String, dynamic> map) {
    return Falta(
      id: map['id'],
      data: DateTime.parse(map['data']),
      periodosFaltados: map['periodosFaltados'],
      disciplinaID: map['disciplinaID'],
    );
  }

  Falta copyWith({
    int? id,
    DateTime? data,
    int? periodosFaltados,
    int? disciplinaID,
  }) {
    return Falta(
      id: id ?? this.id,
      data: data ?? this.data,
      periodosFaltados: periodosFaltados ?? this.periodosFaltados,
      disciplinaID: disciplinaID ?? this.disciplinaID,
    );
  }
}
