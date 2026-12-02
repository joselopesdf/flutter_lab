// M1 · Aula 4 — O MODELO DA AVALIAÇÃO, pensado passo a passo (começa só com o guarda-redes).
// Correr:  dart run --enable-asserts dart_lab/m1/aula04_modelo_avaliacao.dart
//
// Output esperado:
// GR Vozinha · técnica 7.00 · tática 8.00 · física 7.00 → nota final 7.35 (Bom)
// ❌ Falta avaliar: {comunicacao}
// ❌ "reflexos" com nota 12.0 (tem de ser 0 a 10)

// ── PASSO 2 do raciocínio: "cada atributo tem uma categoria, que é uma de 3 opções" → enum
enum Categoria {
  /// Execução das ações ofensivas e defensivas.
  tecnica,

  /// Movimentos, posicionamento e decisões.
  tatica,

  /// Capacidade física. É a que menos pesa.
  fisica,
}

// ── "cada atributo tem um id, um nome e uma categoria" → classe pequenina e const
class Atributo {
  const Atributo(this.id, this.nome, this.categoria);
  final String id;
  final String nome;
  final Categoria categoria;
}

// ── PASSO 3: "a posição é uma de várias opções" → enum (por agora, só uma!)
enum Posicao { guardaRedes }

// ── "cada posição tem os seus atributos e os seus pesos" → uma classe "perfil"
class PerfilPosicao {
  const PerfilPosicao({required this.atributos, required this.pesos});
  final List<Atributo> atributos;
  final Map<Categoria, double> pesos;
}

// ── "é igual para todas as avaliações" → const, num só sítio (fonte única da verdade)
const perfis = <Posicao, PerfilPosicao>{
  Posicao.guardaRedes: PerfilPosicao(
    pesos: {Categoria.tecnica: 0.45, Categoria.tatica: 0.35, Categoria.fisica: 0.20},
    atributos: [
      Atributo('reflexos', 'Defesa de remates', Categoria.tecnica),
      Atributo('saida_baliza', 'Saída da baliza', Categoria.tecnica),
      Atributo('jogo_pes', 'Jogo com os pés', Categoria.tecnica),
      Atributo('posicionamento', 'Posicionamento', Categoria.tatica),
      Atributo('antecipacao_cruzamentos', 'Antecipação a cruzamentos', Categoria.tatica),
      Atributo('comunicacao', 'Comunicação', Categoria.tatica),
      Atributo('explosao', 'Explosão', Categoria.fisica),
      Atributo('elasticidade', 'Elasticidade', Categoria.fisica),
      Atributo('impulsao', 'Impulsão', Categoria.fisica),
    ],
  ),
};

// ── A AVALIAÇÃO: só guarda o que o olheiro DECIDIU. O resto CALCULA-SE.
class Avaliacao {
  // PASSO 6: construtor privado → a única porta é a factory `criar`, que valida.
  const Avaliacao._({
    required this.playerNome,
    required this.posicao,
    required this.notas,
  });

  factory Avaliacao.criar({
    required String playerNome,
    required Posicao posicao,
    required Map<String, double> notas,
  }) {
    final perfil = perfis[posicao]!; // seguro: todas as posições estão no mapa

    // Regra 1: não pode faltar nenhum atributo da posição
    final idsDaPosicao = perfil.atributos.map((a) => a.id).toSet();
    final emFalta = idsDaPosicao.difference(notas.keys.toSet());
    if (emFalta.isNotEmpty) throw ArgumentError('Falta avaliar: $emFalta');

    // Regra 2: cada nota entre 0 e 10
    for (final entrada in notas.entries) {
      if (entrada.value < 0 || entrada.value > 10) {
        throw ArgumentError('"${entrada.key}" com nota ${entrada.value} (tem de ser 0 a 10)');
      }
    }

    return Avaliacao._(
      playerNome: playerNome,
      posicao: posicao,
      notas: Map.unmodifiable(notas),
    );
  }

  // DADOS DE ORIGEM (o que o olheiro decidiu)
  final String playerNome;
  final Posicao posicao;
  final Map<String, double> notas; // PASSO 1: uma nota POR ATRIBUTO

  // DADOS DERIVADOS (calculam-se, nunca se guardam)
  PerfilPosicao get perfil => perfis[posicao]!;

  /// PASSO 4: a média de UMA categoria = média das notas dos atributos dessa categoria.
  double mediaDe(Categoria categoria) {
    final notasDaCategoria = perfil.atributos
        .where((a) => a.categoria == categoria) // os atributos dessa categoria
        .map((a) => notas[a.id]!) //             as notas deles (existem: a factory validou)
        .toList();
    return notasDaCategoria.reduce((a, b) => a + b) / notasDaCategoria.length;
  }

  /// PASSO 5: nota final = soma de (média da categoria × peso da categoria).
  double get notaFinal => Categoria.values.fold(
        0.0,
        (soma, categoria) => soma + mediaDe(categoria) * perfil.pesos[categoria]!,
      );

  String get classificacao {
    if (notaFinal >= 8) return 'Excelente';
    if (notaFinal >= 6.5) return 'Bom';
    return 'A observar';
  }

  String resumo() => 'GR $playerNome · '
      'técnica ${mediaDe(Categoria.tecnica).toStringAsFixed(2)} · '
      'tática ${mediaDe(Categoria.tatica).toStringAsFixed(2)} · '
      'física ${mediaDe(Categoria.fisica).toStringAsFixed(2)} → '
      'nota final ${notaFinal.toStringAsFixed(2)} ($classificacao)';
}

void main() {
  const notasVozinha = {
    'reflexos': 8.0, 'saida_baliza': 7.0, 'jogo_pes': 6.0, //                técnica 7.0
    'posicionamento': 8.0, 'antecipacao_cruzamentos': 7.0, 'comunicacao': 9.0, // tática 8.0
    'explosao': 7.0, 'elasticidade': 6.0, 'impulsao': 8.0, //                física  7.0
  };

  // 0.45×7 + 0.35×8 + 0.20×7 = 3.15 + 2.80 + 1.40 = 7.35
  final vozinha = Avaliacao.criar(
    playerNome: 'Vozinha', posicao: Posicao.guardaRedes, notas: notasVozinha,
  );
  print(vozinha.resumo());

  // Falta a comunicação → tem de falhar
  try {
    Avaliacao.criar(
      playerNome: 'Vozinha', posicao: Posicao.guardaRedes,
      notas: {...notasVozinha}..remove('comunicacao'),
    );
  } on ArgumentError catch (e) {
    print('❌ ${e.message}');
  }

  // Nota 12 → tem de falhar
  try {
    Avaliacao.criar(
      playerNome: 'Vozinha', posicao: Posicao.guardaRedes,
      notas: {...notasVozinha, 'reflexos': 12.0},
    );
  } on ArgumentError catch (e) {
    print('❌ ${e.message}');
  }
}
