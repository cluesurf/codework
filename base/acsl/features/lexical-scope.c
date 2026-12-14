static const int base = 10;
/*@ assigns \nothing;
  @ ensures \result == x + base;
  @*/
int add_base(int x) {
  return x + base;
}
/*@ assigns \nothing;
  @ ensures \result == 15;
  @*/
int caller(void) {
  int base = 100;
  (void)base;
  return add_base(5);
}
