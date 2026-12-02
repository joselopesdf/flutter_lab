double Function(int, int, int) criarAvaliador({
  required int pesoTecnico,
  required int pesoTatico,
  int pesoFisico = 1,
}) {
  return (int tecnica, int tatica, int fisica) {
    final somaPesada =
        tecnica * pesoTecnico + tatica * pesoTatico + fisica * pesoFisico;
    final somaPesos = pesoTecnico + pesoTatico + pesoFisico;
    return somaPesada / somaPesos;
  };
}

void main() {
  final avaliarExtremo =
  criarAvaliador(pesoTecnico: 3, pesoTatico: 1, pesoFisico: 2);
  final avaliarMedio = criarAvaliador(pesoTecnico: 2, pesoTatico: 3);

  final avaliarDefesa = criarAvaliador(pesoTecnico: 1, pesoTatico: 3, pesoFisico: 3);


  final notaExtremo = avaliarExtremo(8, 6, 7);
  final notaMedio = avaliarMedio(8, 6, 7);

  final notaDefesa = avaliarDefesa(8, 6, 7);

  print('Como extremo: ${notaExtremo.toStringAsFixed(2)}');
  print('Como médio:   ${notaMedio.toStringAsFixed(2)}');

  print('Como defesa:  ${notaDefesa.toStringAsFixed(2)}');
}