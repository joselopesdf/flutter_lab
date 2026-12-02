
class Avaliacao {

  final String id;
  final String olheiroId;
  final String playerId;
  final String jogoId;
  final DateTime data;
  final double notaTecnica;
  final double notaTatica;
  final double notaFisica;
  final String? comentario;

 const Avaliacao({
    required this.id,
    required this.olheiroId,
    required this.playerId,
    required this.jogoId,
    required this.data,
    required this.notaTecnica,
    required this.notaTatica,
    required this.notaFisica,
    this.comentario,
  }) : assert(notaTecnica >= 0 && notaTecnica <= 10),
        assert(notaTatica >= 0 && notaTatica <= 10),
        assert(notaFisica >= 0 && notaFisica <= 10);



  factory Avaliacao.fromMap(Map<String, dynamic> map) {


    return Avaliacao(
      id: map['id'] as String,
      olheiroId: map['olheiroId'] as String,
      playerId: map['playerId'] as String,
      jogoId: map['jogoId'] as String,
      data: DateTime.parse(map['data'] as String),
      notaTecnica: (map['notaTecnica'] as String) ? double.parse(map['notaTecnica'] as String) : map['notaTecnica'] ,
      notaTatica: (map['notaTatica'] as String) ? double.parse(map['notaTatica'] as String) : 0.0,
      notaFisica: (map['notaFisica'] as String) ? double.parse(map['notaFisica'] as String

      comentario: map['comentario'] as String?,
    );
  }

  double get media => (notaTecnica + notaTatica + notaFisica) / 3;

  String get classificacao {
    if (media >= 8) return 'Excelente';
    if (media >= 6) return 'Bom';
    return 'A observar';
  }


  String resumo() {
    final comentarioStr = comentario != null ? ' · "$comentario"' : '';
    return 'Avaliacao($playerId por $olheiroId) · média ${media.toStringAsFixed(
        2)} · $classificacao$comentarioStr';
  }

}


void main() {
  // A. Construtor principal, sem comentário
  final a = Avaliacao(
    id: 'a1', olheiroId: 'o1', playerId: 'p1', jogoId: 'j1',
    data: DateTime(2026, 11, 30),
    notaTecnica: 7, notaTatica: 7, notaFisica: 7,
  );
  print('A: ${a.resumo()}');

  // B. Com comentário
  final b = Avaliacao(
    id: 'a2', olheiroId: 'o1', playerId: 'p2', jogoId: 'j1',
    data: DateTime(2026, 11, 30),
    notaTecnica: 9, notaTatica: 7, notaFisica: 9,
    comentario: 'Muito rápido no 1x1',
  );
  print('B: ${b.resumo()}');

  // C. Do "Firestore" (dados sujos: notas em texto, sem comentário)
  final c = Avaliacao.fromMap({
    'id': 'a3', 'olheiroId': 'o2', 'playerId': 'p3', 'jogoId': 'j2',
    'data': '2026-11-29T18:00:00',
    'notaTecnica': '5', 'notaTatica': 5, 'notaFisica': '5',
  });
  print('C: ${c.resumo()}');

  // D. EXPERIÊNCIA: descomenta. Que regra falha? Em que linha aparece o erro?
  // final d = Avaliacao(id: 'a4', olheiroId: 'o1', playerId: 'p1', jogoId: 'j1',
  //   data: DateTime(2026, 11, 30), notaTecnica: 15, notaTatica: 7, notaFisica: 7);
}
