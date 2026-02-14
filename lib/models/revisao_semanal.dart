/// Revisão semanal salva com data e notas.
class RevisaoSemanal {
  RevisaoSemanal({required this.data, required this.valores});

  final DateTime data;
  final List<int> valores;

  Map<String, dynamic> toJson() => {
        'data': data.toIso8601String(),
        'valores': valores,
      };

  factory RevisaoSemanal.fromJson(Map<String, dynamic> json) => RevisaoSemanal(
        data: DateTime.parse(json['data'] as String),
        valores: List<int>.from(json['valores'] as List),
      );
}
