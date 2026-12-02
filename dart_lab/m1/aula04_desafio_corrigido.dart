// M1 · Aula 4 — DESAFIO: a Avaliacao do ScoutPro (V1) — VERSÃO CORRIGIDA.
// Correr:  dart run --enable-asserts dart_lab/m1/aula04_desafio_corrigido.dart
// Os números ①…⑥ correspondem às explicações no chat.


enum Categoria {
  tecnica(0.5),
  tatica(0.3),
  fisica(0.2);

  const Categoria(this.peso);
  final double peso;
}

enum Posicao { defesa, lateral, volante , medio, extremo , avancado }


class Atributo {
  const Atributo(this.id, this.nome, this.categoria);
  final String id;              // 'rececao_pressao' → a chave no Map de notas
  final String nome;            // 'Receção sob pressão' → o que aparece ao utilizador
  final Categoria categoria;    // Categoria.tecnica
}

const atributosPorPosicao = <Posicao, List<Atributo>>{
  Posicao.avancado: [
    Atributo('rececao_pressao', 'Receção sob pressão', Categoria.tecnica),
    Atributo('ataque_profundidade', 'Ataque à profundidade', Categoria.tatica),
    Atributo('aceleracao', 'Aceleração', Categoria.fisica),

  ],

  Posicao.defesa: [
    Atributo('corte', 'Corte', Categoria.tecnica),
    Atributo('antecipação', 'Antecipacao', Categoria.tatica),
    Atributo('forca', 'FORCA', Categoria.fisica),
    // a antecipação (tática) e um atributo físico à tua escolha
  ],
  // As outras posições vêm depois, uma de cada vez 😉
};

class Avaliacao {
  // Construtor PRIVADO: a única forma de criar é pela factory `criar`, que valida.
  const Avaliacao._({
    required this.id,
    required this.olheiroId,
    required this.playerId,
    required this.jogoId,
    required this.data,
    required this.posicao,
    required this.notas,
    this.comentario,
  });

  factory Avaliacao.criar({
    required String id,
    required String olheiroId,
    required String playerId,
    required String jogoId,
    required DateTime data,
    required Posicao posicao,
    required Map<String, double> notas,
    String? comentario,
  }) {
    // Regra 1: a posição tem de ter atributos definidos no catálogo
    final atributos = atributosPorPosicao[posicao];
    if (atributos == null) {
      throw ArgumentError('A posição ${posicao.name} ainda não tem atributos definidos');
    }

    // Regras 2 e 3: cada atributo tem nota, e a nota vai de 0 a 10
    for (final atributo in atributos) {
      final nota = notas[atributo.id];
      if (nota == null) {
        throw ArgumentError('Falta a nota de "${atributo.nome}"');
      }
      if (nota < 0 || nota > 10) {
        throw ArgumentError('"${atributo.nome}": nota $nota fora de 0..10');
      }
    }


    return Avaliacao._(
      id: id,
      olheiroId: olheiroId,
      playerId: playerId,
      jogoId: jogoId,
      data: data,
      posicao: posicao,
      notas: Map.unmodifiable(notas), // ninguém altera as notas depois de criadas
      comentario: comentario,
    );
  }

  // ── DADOS DE ORIGEM (o que o olheiro decidiu)
  final String id;
  final String olheiroId;
  final String playerId;
  final String jogoId;
  final DateTime data;
  final Posicao posicao;
  final Map<String, double> notas;
  final String? comentario;

  // ── DADOS DERIVADOS (calculam-se)

  /// Os atributos desta posição (vêm do catálogo).
  /// O ! é seguro: a factory já garantiu que a posição existe no catálogo.
  List<Atributo> get atributos => atributosPorPosicao[posicao]!;

  /// Nota final = soma de (nota do atributo × peso da categoria dele).
  double get notaFinal => atributos.fold(
    0.0,
        (soma, atributo) => soma + notas[atributo.id]! * atributo.categoria.peso,
  );

  String get classificacao {
    if (notaFinal >= 8) return 'Excelente';
    if (notaFinal >= 6.5) return 'Bom';
    return 'A observar';
  }

  /// O que o jogador recebe: cada atributo com o detalhe, e a nota final.
  String detalhes() {
    final linhas = atributos.map((a) =>
    '  • ${a.nome} (${a.categoria.name}, peso ${(a.categoria.peso * 100).round()}%): '
        '${notas[a.id]}');
    return [
      'Avaliação de $playerId · ${posicao.name}',
      ...linhas,
      '  → Nota final: ${notaFinal.toStringAsFixed(2)} ($classificacao)',
    ].join('\n');
  }
}

void main() {
  // 1. A avaliação do avançado, com o teu exemplo
  final avaliacao = Avaliacao.criar(
    id: 'a1', olheiroId: 'o1', playerId: 'bebe', jogoId: 'j1',
    data: DateTime(2026, 11, 30),
    posicao: Posicao.avancado,
    notas: {'rececao_pressao': 5, 'ataque_profundidade': 7, 'aceleracao': 8},
  );
  print(avaliacao.detalhes());

  // 2. Falta uma nota → tem de falhar
  try {
    Avaliacao.criar(
      id: 'a2', olheiroId: 'o1', playerId: 'bebe', jogoId: 'j1',
      data: DateTime(2026, 11, 30),
      posicao: Posicao.avancado,
      notas: {'rececao_pressao': 5, 'aceleracao': 8},
    );
  } on ArgumentError catch (e) {
    print('❌ ${e.message}');
  }

  // 3. Uma posição sem atributos ainda → tem de falhar
  try {
    Avaliacao.criar(
      id: 'a3', olheiroId: 'o1', playerId: 'logan', jogoId: 'j1',
      data: DateTime(2026, 11, 30),
      posicao: Posicao.defesa,
      notas: {'corte': 8},
    );
  } on ArgumentError catch (e) {
    print('❌ ${e.message}');
  }
}
