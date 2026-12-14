/*@ requires \valid(err);
  @ behavior ok:
  @   assumes b != 0;
  @   assigns *err;
  @   ensures *err == 0 && \result == a / b;
  @ behavior div_zero:
  @   assumes b == 0;
  @   assigns *err;
  @   ensures *err == 1 && \result == 0;
  @*/
int divide_safe(int a, int b, int *err) {
  if (b == 0) { *err = 1; return 0; }
  *err = 0;
  return a / b;
}
/*@ assigns \nothing;
  @ ensures \result == a + b;
  @*/
int add_exact(int a, int b) { return a + b; }
