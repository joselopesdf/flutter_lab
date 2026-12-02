// M1 · Aula 6 — extensions e mixins.
// Correr:  dart run dart_lab/m1/aula06_mixins_extensions.dart

// ── 1. EXTENSIONS: ensinar coisas novas a classes que NÃO são tuas
extension TextoScout on String {
  /// 'ryan mendes' → 'Ryan Mendes'
  String capitalizar() => split(' ')
      .where((p) => p.isNotEmpty)
      .map((p) => p[0].toUpperCase() + p.substring(1).toLowerCase())
      .join(' ');
}

extension Stringfy on int {

  String  get texto => "$this";
}

extension DataScout on DateTime {
  /// A idade de alguém nascido nesta data, hoje.
  int get idadeEmAnos {
    final hoje = DateTime.now();
    var idade = hoje.year - year;
    final aindaNaoFezAnos =
        hoje.month < month || (hoje.month == month && hoje.day < day);
    if (aindaNaoFezAnos) idade--;
    return idade;
  }
}

extension NotasScout on List<double> {
  double get media => isEmpty ? 0 : reduce((a, b) => a + b) / length;
}

// ── 2. MIXINS: uma "caixa de comportamentos" que se mistura em várias classes
mixin Favoritavel {
  final Set<String> _favoritadoPor = {};

  void favoritar(String olheiroId) => _favoritadoPor.add(olheiroId);
  void desfavoritar(String olheiroId) => _favoritadoPor.remove(olheiroId);
  bool eFavoritoDe(String olheiroId) => _favoritadoPor.contains(olheiroId);
  int get totalFavoritos => _favoritadoPor.length;
}

// Duas classes SEM mãe em comum, mas ambas "favoritáveis"
class Jogador with Favoritavel {
  Jogador(this.nome);
  final String nome;
}

class Jogo with Favoritavel {
  Jogo(this.descricao);
  final String descricao;
}


mixin Avaliavel {
  final Map<String, double> _notas = {};

  void avaliar(String olheiroId, double nota) => _notas[olheiroId] = nota;
  void removerAvaliacao(String olheiroId) => _notas.remove(olheiroId);
  double? notaDe(String olheiroId) => _notas[olheiroId];
  double get mediaAvaliacoes =>
      _notas.isEmpty ? 0 : _notas.values.reduce((a, b) => a + b) / _notas.length;
}

void main() {
  // Extensions
  print('A: ${'  ryan   MENDES '.capitalizar()}');
  print('B: idade = ${DateTime(2005, 3, 14).idadeEmAnos}');


  var media = [8.0, 7.0, 6.0].media;
  print('C: média = ${[8.0, 0.0, 6.0].media}');

  // Mixins
  final bebe = Jogador('Bebé');
  final classico = Jogo('Mindelense x Académica');

  bebe.favoritar('olheiro_1');
  bebe.favoritar('olheiro_2');
  bebe.favoritar('olheiro_1'); // repetido: o Set ignora (Aula 3!)
  classico.favoritar('olheiro_1');

  print (45.texto);



  print('D: ${bebe.nome} tem ${bebe.totalFavoritos} favoritos');
  print('E: o olheiro_2 favoritou o jogo? ${classico.eFavoritoDe('olheiro_2')}');
}
