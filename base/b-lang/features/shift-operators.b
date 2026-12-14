main() {
  extrn printf;
  auto left, arithRight, logRight;
  left = 3 << 2;
  arithRight = -16 >> 2;
  /* Mask top 2 bits of 32-bit word for unsigned logical right shift */
  logRight = ((-16) >> 2) & 07777777777;
  printf("%d %d %d*n", left, arithRight, logRight);
}
