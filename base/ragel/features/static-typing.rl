#include <stdio.h>

int lineTotal(int unitPrice, int quantity) {
  return unitPrice * quantity;
}

%%{
  machine typed_total;
  alphtype int;
  main := 15 @{ printf("%d\n", lineTotal(fc, 3)); };
  write data;
}%%
