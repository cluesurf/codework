void main() {
  const maskA = 0xC; // 1100 in binary (12)
  const maskB = 0xA; // 1010 in binary (10)

  final andBits = maskA & maskB;
  final orBits = maskA | maskB;
  final xorBits = maskA ^ maskB;
  final notBits4 = (~maskA) & 0xF;

  print('and=$andBits or=$orBits xor=$xorBits not4=$notBits4');
}
