import 'package:flutter/material.dart';

// M2 Aula 1 — As 3 árvores: o Widget é recriado, o State (no Element) sobrevive.
// Correr: flutter run -t lib/ui/lab/m2_aula01_arvores.dart
//
// ANTES de correr, escreve aqui as tuas previsões:
// P1. Carrego 3x em "+1 golo" (no Marcador) e depois 1x em "Mudar cor" (no pai).
//     O marcador volta a 0 ou fica em 3? Previsão: ?
// P2. Quantas vezes aparece "Marcador: novo Widget" e quantas "Marcador: initState"? Previsão: ?
// P3. Agora carrego em "Trocar tipo" (o pai mostra um Text no lugar do Marcador e depois volta).
//     O marcador volta a 0 ou fica? Previsão: ?

void main() => runApp(const MaterialApp(home: PaiScreen()));

class PaiScreen extends StatefulWidget {
  const PaiScreen({super.key});

  @override
  State<PaiScreen> createState() => _PaiScreenState();
}

class _PaiScreenState extends State<PaiScreen> {
  bool _azul = true;
  bool _mostrarMarcador = true;

  @override
  Widget build(BuildContext context) {
    debugPrint('Pai: build');
    return Scaffold(
      appBar: AppBar(title: const Text('M2 Aula 1 — 3 árvores')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _mostrarMarcador
                ? Marcador(cor: _azul ? Colors.blue : Colors.red)
                : const Text('(sem marcador)'),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => setState(() => _azul = !_azul),
              child: const Text('Mudar cor (pai)'),
            ),
            ElevatedButton(
              onPressed: () => setState(() => _mostrarMarcador = !_mostrarMarcador),
              child: const Text('Trocar tipo'),
            ),
          ],
        ),
      ),
    );
  }
}

class Marcador extends StatefulWidget {
  Marcador({super.key, required this.cor}) {
    debugPrint('Marcador: novo Widget (cor $cor)');
  }

  final Color cor;

  @override
  State<Marcador> createState() => _MarcadorState();
}

class _MarcadorState extends State<Marcador> {
  int _golos = 0;

  @override
  void initState() {
    super.initState();
    debugPrint('Marcador: initState');
  }

  @override
  void didUpdateWidget(Marcador oldWidget) {
    super.didUpdateWidget(oldWidget);
    debugPrint('Marcador: didUpdateWidget (widget novo, mesmo State)');
  }

  @override
  void dispose() {
    debugPrint('Marcador: dispose');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Golos: $_golos',
            style: TextStyle(fontSize: 32, color: widget.cor)),
        TextButton(
          onPressed: () => setState(() => _golos++),
          child: const Text('+1 golo'),
        ),
      ],
    );
  }
}
