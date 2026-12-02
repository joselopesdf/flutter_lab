// M1 · Aula 3 — DESAFIO DE PERFORMANCE: o bug do "lazy" calculado várias vezes.
// Correr:  dart run dart_lab/m1/aula03_performance.dart

class Jogador {
  const Jogador(this.nome, this.idade, this.nota);
  final String nome;
  final int idade;
  final double nota;
}

int vezesQueAvaliou = 0;

/// Simula um cálculo "caro" (por exemplo, uma nota ponderada com muitas estatísticas).
bool eTalento(Jogador j) {
  vezesQueAvaliou++;
  var x = 0.0;
  for (var i = 0; i < 200; i++) {
    x += j.nota * i; // trabalho de propósito
  }
  return j.idade <= 21 && j.nota >= 8.0 && x > 0;
}

void main() {
  // Uma base de dados de scouting com 100 000 jogadores (dados gerados).
  final baseDeDados = List.generate(
    100000,
    (i) => Jogador('Jogador $i', 16 + i % 20, 5 + (i % 50) / 10),
  );

  // ── VERSÃO A: lazy, usado 3 vezes (como acontece num build() mal feito)
  vezesQueAvaliou = 0;
  final relogioA = Stopwatch()..start();
  final talentosLazy = baseDeDados.where(eTalento); // sem .toList()
  final quantosA = talentosLazy.length; //            1.ª vez a percorrer
  final ultimoA = talentosLazy.last.nome; //           2.ª vez
  final nomesA = talentosLazy.map((j) => j.nome).toList(); // 3.ª vez
  relogioA.stop();
  print('A (lazy x3):   $quantosA talentos | último: $ultimoA | ${nomesA.length} nomes');
  print('              ${relogioA.elapsedMilliseconds} ms | avaliações: $vezesQueAvaliou');

  // ── VERSÃO B: calcula UMA vez com .toList() e reutiliza
  vezesQueAvaliou = 0;
  final relogioB = Stopwatch()..start();
  final talentos = baseDeDados.where(eTalento).toList();
  final quantosB = talentos.length;
  final ultimoB = talentos.last.nome;
  final nomesB = talentos.map((j) => j.nome).toList();
  relogioB.stop();
  print('B (toList x1): $quantosB talentos | último: $ultimoB | ${nomesB.length} nomes');
  print('              ${relogioB.elapsedMilliseconds} ms | avaliações: $vezesQueAvaliou');
}
