void main() {
  final golos = marcarGolos(3);            // linha A
  print('Total de golos: $golos');         // linha B
}

int marcarGolos(int remates) {
  var golos = 0;                           // linha C
  for (var i = 1; i <= remates; i++) {
    golos = golos + rematar(i);            // linha D
  }
  return golos;                            // linha E
}

int rematar(int numero) {
  final golo = numero.isOdd ? 1 : 0;       // linha F
  return golo;
}