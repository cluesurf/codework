#define divides(a, b) (((b) % (a)) == 0)

init {
  bool ok = divides(3, 12);
  assert(ok == true)
}
