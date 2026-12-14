mtype = { SICP };
typedef Book {
  mtype title;
  short pages
}

init {
  Book b;
  b.title = SICP;
  b.pages = 657;
  printf("%e (%d pages)\n", b.title, b.pages);
  assert(b.title == SICP && b.pages == 657)
}
