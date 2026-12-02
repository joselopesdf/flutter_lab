// M1 · Aula 3 — coleções (List, Set, Map) e operações de Iterable.
// Correr:  dart run dart_lab/m1/aula03_colecoes.dart
// (Estatísticas fictícias, só para o exercício.)

/// Uma classe pequenina só para termos dados. As classes são a Aula 4. 😉
class Jogador {
  const Jogador(this.nome, this.posicao, this.idade, this.golos, this.nota);

  final String nome;
  final String posicao;
  final int idade;
  final int golos;
  final double nota;

  @override
  String toString() => nome; // para o print mostrar só o nome
}

void main() {
  const plantel = [
    Jogador('Ryan Mendes', 'extremo', 34, 12, 7.8),
    Jogador('Bebé', 'avançado', 35, 9, 7.1),
    Jogador('Garry Rodrigues', 'extremo', 34, 7, 7.4),
    Jogador('Kevin Pina', 'médio', 28, 3, 7.6),
    Jogador('Jovane Cabral', 'extremo', 27, 10, 8.1),
    Jogador('Logan Costa', 'defesa', 25, 2, 7.9),
  ];

  // A. where = FILTRAR (fica só quem passa no teste)
  final extremos = plantel.where((j) => j.posicao == 'extremo').toList();
  print('A: $extremos');

  // B. map = TRANSFORMAR (cada jogador vira outra coisa)
  final nomes = plantel.map((j) => j.nome).toList();
  print('B: $nomes');

  // C. fold = ACUMULAR (juntar tudo num só valor)
  final totalGolos = plantel.fold(0, (soma, j) => soma + j.golos);
  print('C: total de golos = $totalGolos');

  // D. any / every = PERGUNTAS de sim ou não
  print('D: há algum sub-23? ${plantel.any((j) => j.idade <= 23)}');
  print('D: todos marcaram? ${plantel.every((j) => j.golos > 0)}');

  // E. sort = ORDENAR (atenção: o plantel é const! Porque fazemos uma cópia com [...]?)
  final ranking = [...plantel]..sort((a, b) => b.nota.compareTo(a.nota));
  final top3 = ranking.take(3).toList();
  print('E: top 3 por nota = $top3');

  // F. Set = SEM REPETIDOS
  final posicoes = plantel.map((j) => j.posicao).toSet();
  print('F: posições no plantel = $posicoes');

  // G. Map = CHAVE → VALOR (agrupar jogadores por posição)
  final porPosicao = <String, List<String>>{};
  for (final j in plantel) {
    porPosicao.putIfAbsent(j.posicao, () => []).add(j.nome);
  }
  print('G: $porPosicao');

  // H. collection-for + collection-if + spread (como no Flutter!)
  const incluirLesionado = false;
  final convocatoria = [
    'Vozinha',
    for (final j in top3) j.nome,
    if (incluirLesionado) 'Stopira',
    ...['Dylan Tavares', 'Roberto Lopes'],
  ];
  print('H: convocatória = $convocatoria');

  // I. O map é LAZY (preguiçoso): repara na ORDEM dos prints!
  final golosLazy = plantel.map((j) {
    print('   ...a calcular ${j.nome}');
    return j.golos;
  });
  print('I: ainda não usei o resultado');
  print('I: o primeiro é ${golosLazy.first}');
}
