main() {
  extrn printf;
  auto letter, omega;
  /* Single-quoted character constants hold packed word codes */
  letter = 'A';
  omega = 937; /* Unicode U+03A9 (Greek capital omega) */
  printf("%d %d*n", letter, omega);
}
