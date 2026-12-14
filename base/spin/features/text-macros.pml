#define MAX_VALUE(a, b) (((a) > (b)) -> (a) : (b))

init {
  int m1 = MAX_VALUE(10, 25);
  int m2 = MAX_VALUE(3 + 4, 6);
  assert(m1 == 25 && m2 == 7)
}
