void main() {
  final leftShifted = 3 << 2;
  final arithmeticRight = -16 >> 2;
  final logicalRight32 = (-16).toUnsigned(32) >>> 2;

  print('left=$leftShifted arithmetic=$arithmeticRight logical32=$logicalRight32');
}
