// M1 · Aula 10 — o event loop, Future e async/await.
// Correr:  dart run dart_lab/m1/aula10_async.dart
//
// ⚠️ ANTES DE CORRER: escreve num papel a ORDEM em que achas que as linhas aparecem.
//    Depois corre e compara. É este o exercício.

import 'dart:async';

Future<void> main() async {
  print('════ EXERCÍCIO 1: as filas do event loop ════');
  print('1. main: começa');
  Future(() => print('2. Future(...)'));
  scheduleMicrotask(() => print('3. scheduleMicrotask(...)'));
  Future.value().then((_) => print('4. Future.value().then(...)'));
  print('5. main: acaba a parte síncrona');

  // Pausa para os dois exercícios não se misturarem.
  await Future.delayed(const Duration(milliseconds: 100));

  print('\n════ EXERCÍCIO 2: uma função async (como um pedido ao Firestore) ════');
  print('A. ecrã: vou buscar o jogador');
  final pedido = buscarJogador(); // repara: SEM await aqui
  print('B. ecrã: entretanto, a UI continua a desenhar');
  final nome = await pedido; // e AGORA esperamos
  print('C. ecrã: mostrar "$nome"');
}

Future<String> buscarJogador() async {
  print('X. buscarJogador: pedido enviado ao servidor');
  await Future.delayed(const Duration(seconds: 1)); // finge a espera pela internet
  print('Y. buscarJogador: chegou a resposta');
  return 'Bebé';
}
