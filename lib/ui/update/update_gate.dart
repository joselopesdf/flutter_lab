
import 'package:flutter/material.dart';

import '../../data/services/update_service.dart';
import '../../domain/models/update_status.dart';

class UpdateGate extends StatefulWidget {
  const UpdateGate({super.key, required this.child});

  final Widget child;

  @override
  State<UpdateGate> createState() => _UpdateGateState();
}

class _UpdateGateState extends State<UpdateGate> {
  @override
  void initState() {
    super.initState();
    _checkForUpdate();
  }

  Future<void> _checkForUpdate() async {
    final status = await UpdateService().check();
    if (!mounted) return;

    switch (status) {
      case UpdateStatus.upToDate:
        return;
      case UpdateStatus.optional:
        _showUpdateDialog(isRequired: false);
      case UpdateStatus.required:
        _showUpdateDialog(isRequired: true);
    }
  }

  void _showUpdateDialog({required bool isRequired}) {
    showDialog<void>(
      context: context,
      barrierDismissible: !isRequired,
      builder: (dialogContext) => PopScope(
        canPop: !isRequired,
        child: AlertDialog(
          title: Text(
            isRequired ? 'Atualização obrigatória' : 'Nova versão disponível',
          ),
          content: Text(
            isRequired
                ? 'Esta versão já não é suportada. Atualiza para continuar.'
                : 'Há uma versão nova com melhorias. Queres atualizar agora?',
          ),
          actions: [
            if (!isRequired)
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('Mais tarde'),
              ),
            FilledButton(
              onPressed: _openUpdate,
              child: const Text('Atualizar'),
            ),
          ],
        ),
      ),
    );
  }

  void _openUpdate() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Aqui abriríamos a loja ou o App Tester')),
    );
  }

  @override
  Widget build(BuildContext context) => widget.child;
}