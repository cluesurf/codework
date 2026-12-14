values[4] 10, 20, 30, 40;

main() {
  extrn values, printf;
  auto ptr, third, diff;
  ptr = &values[0];
  third = *(ptr + 2);
  diff = (ptr + 3) - ptr;
  /* Prints 30 and 3 (word-addressed pointer arithmetic) */
  printf("%d %d*n", third, diff);
}
