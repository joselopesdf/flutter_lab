// M1 · Aula 1 — DESAFIO: a ficha do jogador.
// Correr:  dart run dart_lab/m1/aula01_desafio.dart
//
// Objetivo (o output tem de ser EXATAMENTE este):
// Ficha: Ryan Mendes | Clube: Agente livre | Escalão: sub-23 | Posições: [extremo, avançado] | Subs máx: 5
//
// Regras: ❌ proibido usar `!`   ❌ nada de `var` para valores que nunca mudam
// Preenche cada ____ e cada TODO. Não há solução escrita aqui. 😉

void main() {
  // TODO 1: constante com o máximo de substituições (5). final ou const?
    const  maxSubstituicoes = 8;

  // TODO 2: momento em que a ficha foi criada. final ou const?
   final  criadaEm = DateTime.now();

  // TODO 3: dados do jogador
  String nome = 'Ryan Mendes';          // nunca pode ser nulo → que tipo?
  String? clube = null;                  // pode ser nulo (nulo = sem clube) → que tipo?
  const String idadeTexto = 'dezanove';            // vem de um formulário (texto)
  int? idade =  int.tryParse(idadeTexto);      // converter SEM rebentar → que método e que tipo?

  // TODO 6: lista de posições; depois junta 'avançado'. final ou const?
  final posicoes = ['extremo'];

    posicoes.add('avançado');
    // TODO: junta 'avançado' à lista

  // TODO 7: variável late `resumo`, com valor dado só no fim
  late String resumo;
  resumo = 'Ficha: $nome | Clube: ${descreverClube(clube)} | '
      'Escalão: ${escalao(idade)} | Posições: $posicoes | Subs máx: $maxSubstituicoes';

  print(resumo);
  print('(ficha criada em $criadaEm)');
}

// TODO 4: devolve o clube, ou 'Agente livre' se for nulo. NUMA SÓ LINHA.
String descreverClube(String? clube) => clube ?? 'Agente livre';

// TODO 5: null → 'idade desconhecida' | <18 → 'sub-18' | <=23 → 'sub-23' | resto → 'sénior'
// Usa promoção de tipo (flow analysis), sem `!`.
String escalao(int? idade) {

  if (idade != null)  {

if (idade < 18) return 'sub-18';
    if (idade <= 23) return 'sub-23';
    return 'sénior';

  };

if (idade <= 23) return 'sub-23';
    return 'sénior';

  };

  return 'idade desconhecida' ;


}

// Testes de robustez (muda e volta a correr):
// T1: idadeTexto = 'dezanove'  → Escalão: idade desconhecida (sem rebentar)
// T2: clube = 'Sporting CP'    → Clube: Sporting CP
// T3: idadeTexto = '16'        → Escalão: sub-18
