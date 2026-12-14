#define MAX_VALUE(a, b) (((a) > (b)) ? (a) : (b))

int *run_macro() {
  int first = MAX_VALUE(10, 25);
  int second = MAX_VALUE(3 + 4, 6);
  return ({ first, second });
}
