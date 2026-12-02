// M1 · Aula 5 — herança e sealed: os EVENTOS DE UM JOGO.
// Correr:  dart run dart_lab/m1/aula05_sealed.dart

// ── 1. A classe "mãe": sealed = a lista de filhos é FECHADA (só os deste ficheiro).
//       Também é abstract: não se cria um "EventoJogo" genérico, só golos, cartões...
sealed class EventoJogo {
  const EventoJogo(this.minuto); // o que TODOS os eventos têm em comum
  final int minuto;
}

// ── 2. Os filhos: cada um HERDA o minuto (extends) e junta os SEUS dados.
class Golo extends EventoJogo {
  const Golo(super.minuto, {required this.marcador, this.assistente});
  final String marcador;
  final String? assistente; // nem todos os golos têm assistência
}

class Cartao extends EventoJogo {
  const Cartao(super.minuto, {required this.jogador, required this.vermelho});
  final String jogador;
  final bool vermelho;
}

class Substituicao extends EventoJogo {
  const Substituicao(super.minuto, {required this.sai, required this.entra});
  final String sai;
  final String entra;
}

// ── 3. O relato: um switch que trata CADA tipo de evento.
//       Como EventoJogo é sealed, o Dart SABE que só há estes 3 tipos,
//       e obriga-te a tratar TODOS (switch exaustivo).
String relatar(EventoJogo evento) => switch (evento) {
      Golo(:final marcador, :final assistente) =>
        "⚽ ${evento.minuto}' Golo de $marcador${assistente != null ? ' (assist. $assistente)' : ''}",
      Cartao(:final jogador, vermelho: true) =>
        "🟥 ${evento.minuto}' Vermelho para $jogador",
      Cartao(:final jogador) => "🟨 ${evento.minuto}' Amarelo para $jogador",
      Substituicao(:final sai, :final entra) =>
        "🔄 ${evento.minuto}' Sai $sai, entra $entra",
    };

void main() {
  const jogo = <EventoJogo>[
    Golo(12, marcador: 'Bebé', assistente: 'Ryan Mendes'),
    Cartao(34, jogador: 'Stopira', vermelho: false),
    Substituicao(60, sai: 'Bebé', entra: 'Gilson Tavares'),
    Golo(78, marcador: 'Jovane Cabral'),
    Cartao(88, jogador: 'Logan Costa', vermelho: true),
  ];

  for (final evento in jogo) {
    print(relatar(evento));
  }

  // EXPERIÊNCIA 1 (a mais importante): descomenta a classe Lesao abaixo e corre.
  // O que é que o Dart diz sobre a função relatar? Porquê?
}

// class Lesao extends EventoJogo {
//   const Lesao(super.minuto, {required this.jogador});
//   final String jogador;
// }
