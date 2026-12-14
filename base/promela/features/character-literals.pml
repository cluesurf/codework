init {
  byte letter = 'A';
  int omega = 937; // Unicode scalar value U+03A9 for 'Ω'
  assert(letter == 65);
  assert(omega == 0x03A9);
  printf("letter=%d omega=%d\n", letter, omega);
}
