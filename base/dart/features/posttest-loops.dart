int countDigits(int n) {
  var digits = 0;
  var value = n.abs();
  do {
    value ~/= 10;
    digits++;
  } while (value > 0);
  return digits;
}

void main() {
  print(countDigits(0));
  print(countDigits(4096));
}
