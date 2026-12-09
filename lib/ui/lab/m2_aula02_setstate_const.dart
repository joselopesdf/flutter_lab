import 'package:flutter/material.dart';

// M2 Aula 2 — setState reconstrói o quê? E quanto poupa o `const`?
// Correr: flutter run -t lib/ui/lab/m2_aula02_setstate_const.dart
//
// ANTES de correr, escreve aqui as tuas previsões:
// P1. Carrego 3x em "+1 (Pai)". Quantas vezes aparece na consola:
//     "build: Etiqueta SEM const"? Previsão: ?
//     "build: Etiqueta COM const"? Previsão: ?
// P2. Carrego 3x em "+1 (só o Banco)". Aparece "Pai: build"? Previsão: ?
//     E "build: Etiqueta SEM const"? Previsão: ?
// P3. Numa frase: o setState reconstrói a app toda, ou só uma parte? Qual? Previsão: ?

void main() => runApp(const MaterialApp(home: PaiScreen()));

class PaiScreen extends StatefulWidget {
  const PaiScreen({super.key});

  @override
  State<PaiScreen> createState() => _PaiScreenState();
}

class _PaiScreenState extends State<PaiScreen> {
  int _golosEquipa = 0;

  @override
  Widget build(BuildContext context) {
    debugPrint('Pai: build (golos da equipa = $_golosEquipa)');
    return Scaffold(
      appBar: AppBar(title: const Text('M2 Aula 2 — setState e const')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Golos da equipa: $_golosEquipa',
                style: const TextStyle(fontSize: 28)),
            // ignore: prefer_const_constructors
            Etiqueta(texto: 'SEM const'),
            const Etiqueta(texto: 'COM const'),
            ElevatedButton(
              onPressed: () => setState(() => _golosEquipa++),
              child: const Text('+1 (Pai)'),
            ),
            const SizedBox(height: 32),
             Banco(),
          ],
        ),
      ),
    );
  }
}

class Etiqueta extends StatelessWidget {
  const Etiqueta({super.key, required this.texto});

  final String texto;

  @override
  Widget build(BuildContext context) {
    debugPrint('build: Etiqueta $texto');
    return Text('Etiqueta $texto');
  }
}

class Banco extends StatefulWidget {
  const Banco({super.key});

  @override
  State<Banco> createState() => _BancoState();
}

class _BancoState extends State<Banco> {
  int _suplentesAquecer = 0;

  @override
  Widget build(BuildContext context) {
    debugPrint('Banco: build (suplentes = $_suplentesAquecer)');
    return Column(
      children: [
        Text('Suplentes a aquecer: $_suplentesAquecer'),
        OutlinedButton(
          onPressed: () => setState(() => _suplentesAquecer++),
          child: const Text('+1 (só o Banco)'),
        ),
      ],
    );
  }
}
