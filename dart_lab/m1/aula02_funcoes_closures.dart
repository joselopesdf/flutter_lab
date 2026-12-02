// M1 · Aula 2 — funções, scope e closures.
// Correr:  dart run dart_lab/m1/aula02_funcoes_closures.dart

void main() {
  // ── 1. Parâmetros: posicional + nomeados (required e com valor por defeito)
  print('A: ${descreverJogador('Ryan', idade: 27)}');
  print('B: ${descreverJogador('Bebé', idade: 33, clube: 'Estoril')}');

  // ── 2. Funções como valor (first-class)
  int Function(int, int) somar = (a, b) => a + b;
  print('C: golos totais = ${somar(2, 3)}');

  final convocados = ['Ryan', 'Bebé', 'Garry'];
  convocados.forEach((nome) => print('D: convocado $nome')); // função anónima como argumento

  // ── 3. Scope (âmbito)
  final equipa = 'Tubarões Azuis';
  void anunciar() {
    final jogo = 'vs Gana';
    print('E: $equipa joga $jogo'); // a função de dentro VÊ a variável de fora
  }
  anunciar();
  // print(jogo); // ← EXPERIÊNCIA 1: descomenta esta linha. O que acontece?

  // ── 4. Closures
  final contarCaboVerde = criarContadorDeGolos('Cabo Verde');

  final contarGana = criarContadorDeGolos('Gana');

  contarCaboVerde(); // F
  contarCaboVerde(); // G
  contarGana();      // H
  contarCaboVerde(); // I
}

String descreverJogador(
  String nome, {
  required int idade,
  String clube = 'sem clube',
}) =>
    '$nome, $idade anos, $clube';

/// Fábrica de contadores: cada chamada cria um contador NOVO, com memória própria.
void Function() criarContadorDeGolos(String equipa) {
  var golos = 0; // variável LOCAL desta função
  return () {
    golos++; // 🐞 MINI-EXERCÍCIO: breakpoint aqui
    print('$equipa: $golos golo(s)');
  };
}
