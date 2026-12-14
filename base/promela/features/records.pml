typedef Book {
  byte titleCode;
  int pages;
};

init {
  Book sicp;
  sicp.titleCode = 1;
  sicp.pages = 657;
  assert(sicp.pages == 657);
  printf("SICP (%d pages)\n", sicp.pages);
}
