#define MAX_VALUE(a, b) (((a) > (b)) -> (a) : (b))

init {
  int first = MAX_VALUE(10, 25);
  int second = MAX_VALUE(3 + 4, 6);
  assert(first == 25 && second == 7);
}
