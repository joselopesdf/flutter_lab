// M1 · Aula 4 — V2: AVALIAÇÃO POR POSIÇÃO, com pesos por categoria.
// Correr:  dart run --enable-asserts dart_lab/m1/aula04_v2_avaliacao_por_posicao.dart
//
// O CATÁLOGO (conhecimento de futebol) está pronto. A LÓGICA é contigo: procura os TODO.
//
// Output esperado:
// 1: Avaliacao(bebe · avançado) · técnica 7.00 · tática 7.00 · física 8.00 · ponderada 7.20 · Bom
// 2: ❌ Atributos em falta para avançado: {finalizacao}
// 3: ❌ Atributos que não são de avançado: {reflexos}
// 4: ❌ Nota fora de 0..10 em "forca": 12.0

// ════════════════════════════════════════════════════════════════
// 1. AS PEÇAS DO DOMÍNIO
// ════════════════════════════════════════════════════════════════

/// As 3 dimensões da avaliação (definições do analista):
enum Categoria {
  /// Execução das ações ofensivas e defensivas (passe, drible, remate, desarme...).
  tecnica,

  /// Movimentos, posicionamento e tomada de decisão nas ações ofensivas e defensivas.
  tatica,

  /// Capacidade física (velocidade, força, resistência...). Regra: é a que MENOS pesa.
  fisica,
}

class Atributo {
  const Atributo(this.id, this.nome, this.categoria);
  final String id; // chave usada no Map de notas (ex.: 'finalizacao')
  final String nome; // para mostrar no ecrã (ex.: 'Finalização')
  final Categoria categoria;
}

/// O "perfil" de uma posição: que atributos se avaliam e quanto pesa cada categoria.
class PerfilDePosicao {
  const PerfilDePosicao({required this.atributos, required this.pesos});
  final List<Atributo> atributos; // 9 atributos: 3 por categoria
  final Map<Categoria, double> pesos; // devem somar 1.0
}

enum Posicao { guardaRedes, defesaCentral, lateral, medio, extremo, avancado }

// ════════════════════════════════════════════════════════════════
// 2. O CATÁLOGO — fonte ÚNICA da verdade (igual para todas as avaliações)
//    Os pesos são uma DECISÃO DE NEGÓCIO: ajusta-os com o teu olho de analista.
// ════════════════════════════════════════════════════════════════

const catalogo = <Posicao, PerfilDePosicao>{
  Posicao.guardaRedes: PerfilDePosicao(
    pesos: {Categoria.tecnica: 0.45, Categoria.tatica: 0.35, Categoria.fisica: 0.20},
    atributos: [
      Atributo('reflexos', 'Defesa de remates', Categoria.tecnica),
      Atributo('saida_bola', 'Saída de bola (sair a jogar)', Categoria.tecnica),
      Atributo('dominio_cruzamentos', 'Domínio de cruzamentos', Categoria.tecnica),
      Atributo('posicionamento_gr', 'Posicionamento na baliza', Categoria.tatica),
      Atributo('antecipacao_cruzamentos', 'Antecipação a cruzamentos', Categoria.tatica),
      Atributo('comunicacao', 'Comunicação e organização', Categoria.tatica),
      Atributo('explosao_gr', 'Explosão', Categoria.fisica),
      Atributo('elasticidade', 'Elasticidade', Categoria.fisica),
      Atributo('impulsao_gr', 'Impulsão', Categoria.fisica),
    ],
  ),
  Posicao.defesaCentral: PerfilDePosicao(
    pesos: {Categoria.tecnica: 0.35, Categoria.tatica: 0.45, Categoria.fisica: 0.20},
    atributos: [
      Atributo('desarme', 'Desarme', Categoria.tecnica),
      Atributo('passe_longo_dc', 'Passe longo', Categoria.tecnica),
      Atributo('jogo_aereo', 'Jogo aéreo', Categoria.tecnica),
      Atributo('posicionamento_dc', 'Posicionamento', Categoria.tatica),
      Atributo('marcacao', 'Marcação', Categoria.tatica),
      Atributo('antecipacao', 'Antecipação', Categoria.tatica),
      Atributo('forca_dc', 'Força', Categoria.fisica),
      Atributo('velocidade_dc', 'Velocidade', Categoria.fisica),
      Atributo('impulsao_dc', 'Impulsão', Categoria.fisica),
    ],
  ),
  Posicao.lateral: PerfilDePosicao(
    pesos: {Categoria.tecnica: 0.40, Categoria.tatica: 0.35, Categoria.fisica: 0.25},
    atributos: [
      Atributo('cruzamento_lat', 'Cruzamento', Categoria.tecnica),
      Atributo('conducao', 'Condução', Categoria.tecnica),
      Atributo('desarme_lat', 'Desarme', Categoria.tecnica),
      Atributo('projecao', 'Projeção ofensiva', Categoria.tatica),
      Atributo('recuperacao', 'Recuperação defensiva', Categoria.tatica),
      Atributo('cobertura', 'Cobertura', Categoria.tatica),
      Atributo('resistencia_lat', 'Resistência', Categoria.fisica),
      Atributo('velocidade_lat', 'Velocidade', Categoria.fisica),
      Atributo('aceleracao_lat', 'Aceleração', Categoria.fisica),
    ],
  ),
  Posicao.medio: PerfilDePosicao(
    pesos: {Categoria.tecnica: 0.40, Categoria.tatica: 0.40, Categoria.fisica: 0.20},
    atributos: [
      Atributo('passe_curto', 'Passe curto', Categoria.tecnica),
      Atributo('rececao_orientada', 'Receção orientada', Categoria.tecnica),
      Atributo('passe_longo_med', 'Passe longo', Categoria.tecnica),
      Atributo('visao_jogo', 'Visão de jogo', Categoria.tatica),
      Atributo('pressao_med', 'Pressão', Categoria.tatica),
      Atributo('ocupacao_espacos', 'Ocupação de espaços', Categoria.tatica),
      Atributo('resistencia_med', 'Resistência', Categoria.fisica),
      Atributo('agilidade_med', 'Agilidade', Categoria.fisica),
      Atributo('forca_med', 'Força', Categoria.fisica),
    ],
  ),
  Posicao.extremo: PerfilDePosicao(
    pesos: {Categoria.tecnica: 0.50, Categoria.tatica: 0.30, Categoria.fisica: 0.20},
    atributos: [
      Atributo('drible', 'Drible', Categoria.tecnica),
      Atributo('cruzamento_ext', 'Cruzamento', Categoria.tecnica),
      Atributo('finalizacao_ext', 'Finalização', Categoria.tecnica),
      Atributo('ruturas', 'Movimentos de rutura', Categoria.tatica),
      Atributo('decisao_1x1', 'Decisão no 1x1', Categoria.tatica),
      Atributo('trabalho_defensivo', 'Trabalho defensivo', Categoria.tatica),
      Atributo('velocidade_ext', 'Velocidade', Categoria.fisica),
      Atributo('aceleracao_ext', 'Aceleração', Categoria.fisica),
      Atributo('agilidade_ext', 'Agilidade', Categoria.fisica),
    ],
  ),
  Posicao.avancado: PerfilDePosicao(
    pesos: {Categoria.tecnica: 0.45, Categoria.tatica: 0.35, Categoria.fisica: 0.20},
    atributos: [
      Atributo('finalizacao', 'Finalização', Categoria.tecnica),
      Atributo('jogo_cabeca', 'Jogo de cabeça', Categoria.tecnica),
      Atributo('rececao_costas', 'Receção de costas', Categoria.tecnica),
      Atributo('desmarcacao', 'Desmarcação', Categoria.tatica),
      Atributo('pivo', 'Jogo de pivô', Categoria.tatica),
      Atributo('pressao_alta', 'Pressão alta', Categoria.tatica),
      Atributo('forca', 'Força', Categoria.fisica),
      Atributo('explosao', 'Explosão', Categoria.fisica),
      Atributo('impulsao', 'Impulsão', Categoria.fisica),
    ],
  ),
};

// ════════════════════════════════════════════════════════════════
// 3. A AVALIAÇÃO V2 — a única porta de entrada é a factory `criar`, que valida tudo
// ════════════════════════════════════════════════════════════════

class Avaliacao {
  /// Construtor PRIVADO: ninguém de fora cria uma Avaliacao sem passar pela validação.
  const Avaliacao._({
    required this.id,
    required this.olheiroId,
    required this.playerId,
    required this.posicao,
    required this.notas,
    this.comentario,
  });

  factory Avaliacao.criar({
    required String id,
    required String olheiroId,
    required String playerId,
    required Posicao posicao,
    required Map<String, double> notas,
    String? comentario,
  }) {
    final perfil = catalogo[posicao]!; // seguro: o catálogo tem TODAS as posições
    final esperados = perfil.atributos.map((a) => a.id).toSet();
    final recebidos = notas.keys.toSet();

    // TODO A: regra "não pode faltar nenhum atributo da posição"
    //   Pista: esperados.difference(recebidos) → os que faltam (um Set)
    //   Se não estiver vazio: throw ArgumentError('Atributos em falta para ${posicao.name}: ...');

    // TODO B: regra "não pode haver atributos de outra posição"
    //   Pista: recebidos.difference(esperados) → os que sobram

    // TODO C: regra "cada nota entre 0 e 10"
    //   Pista: for (final entrada in notas.entries) { ... }
    //   Mensagem: 'Nota fora de 0..10 em "${entrada.key}": ${entrada.value}'

    return Avaliacao._(
      id: id,
      olheiroId: olheiroId,
      playerId: playerId,
      posicao: posicao,
      notas: Map.unmodifiable(notas), // cópia que NINGUÉM pode alterar depois
      comentario: comentario,
    );
  }

  final String id;
  final String olheiroId;
  final String playerId;
  final Posicao posicao;
  final Map<String, double> notas; // ex.: {'finalizacao': 8, 'pivo': 7, ...}
  final String? comentario;

  PerfilDePosicao get perfil => catalogo[posicao]!;

  /// TODO D: média das notas de UMA categoria (ex.: só as técnicas).
  /// Pista: perfil.atributos.where((a) => a.categoria == categoria) → os 3 atributos
  ///        depois busca a nota de cada um em notas[a.id] e faz a média.
  double mediaDe(Categoria categoria) {
    return 0; // substitui
  }

  /// TODO E: média PONDERADA = soma de (mediaDe(categoria) × peso da categoria).
  /// Pista: Categoria.values percorre as 3 categorias; perfil.pesos[categoria]
  double get mediaPonderada {
    return 0; // substitui
  }

  String get classificacao {
    if (mediaPonderada >= 8) return 'Excelente';
    if (mediaPonderada >= 6.5) return 'Bom';
    return 'A observar';
  }

  String resumo() =>
      'Avaliacao($playerId · ${_nomePosicao(posicao)}) · '
      'técnica ${mediaDe(Categoria.tecnica).toStringAsFixed(2)} · '
      'tática ${mediaDe(Categoria.tatica).toStringAsFixed(2)} · '
      'física ${mediaDe(Categoria.fisica).toStringAsFixed(2)} · '
      'ponderada ${mediaPonderada.toStringAsFixed(2)} · $classificacao';

  static String _nomePosicao(Posicao p) => switch (p) {
        Posicao.guardaRedes => 'guarda-redes',
        Posicao.defesaCentral => 'defesa central',
        Posicao.lateral => 'lateral',
        Posicao.medio => 'médio',
        Posicao.extremo => 'extremo',
        Posicao.avancado => 'avançado',
      };
}

// ════════════════════════════════════════════════════════════════
// 4. OS TESTES
// ════════════════════════════════════════════════════════════════

void main() {
  const notasBebe = {
    'finalizacao': 8.0, 'jogo_cabeca': 7.0, 'rececao_costas': 6.0, // técnica → 7.0
    'desmarcacao': 8.0, 'pivo': 7.0, 'pressao_alta': 6.0, //         tática  → 7.0
    'forca': 9.0, 'explosao': 7.0, 'impulsao': 8.0, //               física  → 8.0
  };

  // 1. Avaliação certa → 0.45×7 + 0.35×7 + 0.20×8 = 7.20
  final ok = Avaliacao.criar(
    id: 'a1', olheiroId: 'o1', playerId: 'bebe',
    posicao: Posicao.avancado, notas: notasBebe,
  );
  print('1: ${ok.resumo()}');

  // 2. Falta a finalização → tem de FALHAR
  tentar('2', () => Avaliacao.criar(
        id: 'a2', olheiroId: 'o1', playerId: 'bebe', posicao: Posicao.avancado,
        notas: {...notasBebe}..remove('finalizacao'),
      ));

  // 3. Tem 'reflexos' (de guarda-redes) → tem de FALHAR
  tentar('3', () => Avaliacao.criar(
        id: 'a3', olheiroId: 'o1', playerId: 'bebe', posicao: Posicao.avancado,
        notas: {...notasBebe, 'reflexos': 7.0},
      ));

  // 4. Nota 12 na força → tem de FALHAR
  tentar('4', () => Avaliacao.criar(
        id: 'a4', olheiroId: 'o1', playerId: 'bebe', posicao: Posicao.avancado,
        notas: {...notasBebe, 'forca': 12.0},
      ));
}

/// Corre uma criação que DEVE falhar e mostra a mensagem do erro.
void tentar(String etiqueta, void Function() acao) {
  try {
    acao();
    print('$etiqueta: ⚠️ ERRO DO TESTE: devia ter falhado e não falhou!');
  } on ArgumentError catch (e) {
    print('$etiqueta: ❌ ${e.message}');
  }
}
