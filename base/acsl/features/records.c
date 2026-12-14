#include <stdio.h>
typedef struct {
  const char *title;
  int pages;
} Book;
/*@ requires \valid(out + (0 .. size - 1)) && size > 0;
  @ assigns out[0 .. size - 1];
  @*/
int format_book(char *out, size_t size) {
  const Book b = { "SICP", 657 };
  //@ assert b.pages == 657;
  return snprintf(out, size, "%s (%d pages)", b.title, b.pages);
}
