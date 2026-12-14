main() {
  extrn printf;
  auto count, ptr;
  count = 10;
  ptr = &count;
  *ptr = 25;
  /* Modifies count through its raw word address */
  printf("%d*n", count);
}
