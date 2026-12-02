// M1 · Aula 1 — tipos, null safety, final/const/late.
// Correr no terminal, na raiz do projeto:
//   dart run dart_lab/m1/aula01_tipos_null_safety.dart

void main() {
  // 1. final vs const
  const maxJogadoresEmCampo = 11;
  final inicioDoJogo = DateTime.now();
  print('Em campo: $maxJogadoresEmCampo | Início: $inicioDoJogo');

  // 2. String vs String?
  String nome = 'Ryan Mendes';
  String? alcunha;
  int? camisola = int.tryParse('10');

  // 3. Os operadores do nulo
  print('A: ${alcunha?.length}');
  print('B: ${alcunha ?? 'sem alcunha'}');
  alcunha ??= 'Ryan';
  print('C: ${alcunha.length}'); // flow analysis: agora o Dart sabe que não é nulo

  // 4. late
  late final String posicao;
  posicao = definirPosicao(camisola);
  print('D: $nome joga a $posicao');

  // 5. O perigo do !
  String? treinador;
  print('E: ${treinador!.length}');
}

String definirPosicao(int? numero) {
  if (numero == null) return 'desconhecida';
  // Daqui para baixo, o Dart sabe que 'numero' é int (promoção de tipo)
  if (numero <= 5) return 'defesa';
  if (numero <= 8) return 'médio';
  return 'avançado';
}
