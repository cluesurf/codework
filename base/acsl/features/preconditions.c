/*@ requires b != 0 && !(a == -2147483648 && b == -1);
  @ assigns \nothing;
  @ ensures \result == a / b;
  @*/
int safe_div(int a, int b) {
  return a / b;
}
/*@ assigns \nothing;
  @*/
int guarded_call(int a, int b) {
  if (b != 0) {
    return safe_div(a, b);
  }
  return 0;
}
