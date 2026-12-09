import 'package:flutter/material.dart';

// Aula 10 — setState depois de await.
// Correr só esta mini app:
//   flutter run -t lib/ui/lab/aula10_mounted_demo.dart

void main() => runApp(const MaterialApp(home: InicioScreen()));

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Início')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const GuardarScreen()),
          ),
          child: const Text('Abrir ecrã Guardar'),
        ),
      ),
    );
  }
}


class GuardarScreen extends StatefulWidget {
  const GuardarScreen({super.key});

  @override
  State<GuardarScreen> createState() => _GuardarScreenState();
}

class _GuardarScreenState extends State<GuardarScreen> {
  bool _aGuardar = false;

  Future<void> _guardar() async {
    setState(() => _aGuardar = true);
    debugPrint('1. pedido enviado');
    await Future.delayed(const Duration(seconds: 3)); // finge o servidor
    debugPrint('2. servidor respondeu');

    if (!mounted) {
      debugPrint('3. ecrã já não está montado, não faz setState');
      return;
    }

    setState(() => _aGuardar = false);
    debugPrint('3. setState feito');
  }

  @override
  void dispose() {
    debugPrint('X. ecrã destruído (dispose)');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Guardar')),
      body: Center(
        child: _aGuardar
            ? const CircularProgressIndicator()
            : ElevatedButton(onPressed: _guardar, child: const Text('Guardar')),
      ),
    );
  }
}
