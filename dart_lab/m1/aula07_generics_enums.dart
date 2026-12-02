// M1 · Aula 7 — generics e enums avançados.
// Correr:  dart run dart_lab/m1/aula07_generics_enums.dart

// ── 1. ENUM AVANÇADO: cada posição carrega os seus dados e sabe fazer coisas
enum Posicao {
  guardaRedes('GR', 'Guarda-redes', 1),
  defesa('DC', 'Defesa central', 2),
  medio('MC', 'Médio', 3),
  avancado('PL', 'Avançado', 4);

  const Posicao(this.sigla, this.nome, this.linha);
  final String sigla;
  final String nome;
  final int linha; // 1 = mais recuado, 4 = mais avançado

  bool get eDefensiva => linha <= 2;

  /// Encontra uma posição pela sigla (ex.: 'PL' → avançado). null se não existir.
  static Posicao? daSigla(String sigla) {
    for (final p in values) {
      if (p.sigla == sigla) return p;
    }
    return null;
  }
}

// ── 2. CLASSE GENÉRICA: uma "página" de resultados de QUALQUER tipo
class Pagina<T> {
  const Pagina({required this.itens, required this.numero, required this.temMais});
  final List<T> itens; // T = o tipo dos itens (String, Posicao, Jogador...)
  final int numero;
  final bool temMais;

  /// Transforma cada item noutra coisa, mantendo a página. R = o tipo novo.
  Pagina<R> mapear<R>(R Function(T item) transformar) => Pagina(
        itens: itens.map(transformar).toList(),
        numero: numero,
        temMais: temMais,
      );
}

// ── 3. FUNÇÃO GENÉRICA COM RESTRIÇÃO: só aceita números (int, double...)
double media<T extends num>(List<T> valores) =>
    valores.isEmpty ? 0 : valores.fold<double>(0, (soma, v) => soma + v) / valores.length;

void main() {
  // Enum avançado
  print('A: ${Posicao.avancado.nome} (${Posicao.avancado.sigla})');
  print('B: o médio é defensivo? ${Posicao.medio.eDefensiva}');
  print('C: todas as posições: ${Posicao.values.map((p) => p.sigla).toList()}');
  print('D: a sigla "DC" é: ${Posicao.daSigla('DC')?.nome}');
  print('E: a sigla "XX" é: ${Posicao.daSigla('XX')?.nome ?? 'desconhecida'}');

  // Classe genérica: a MESMA Pagina, com tipos diferentes
  const nomes = Pagina<String>(itens: ['Bebé', 'Ryan'], numero: 1, temMais: true);
  final tamanhos = nomes.mapear((nome) => nome.length); // Pagina<int>
  print('F: ${nomes.itens} → ${tamanhos.itens} (tipo: ${tamanhos.runtimeType})');

  // Função genérica com restrição
  print('G: média de ints = ${media([8, 6, 7])}');
  print('H: média de doubles = ${media([7.5, 8.5])}');
  // EXPERIÊNCIA: descomenta. Porque é que o Dart não deixa?
  // print(media(['oito', 'seis']));
}
