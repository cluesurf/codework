/*@ assigns \nothing;
  @ ensures \result == 35;
  @*/
int shadowed_total(void) {
  int total = 10;
  int inner_total = 0;
  {
    int total = 25;
    inner_total = total;
  }
  //@ assert inner_total == 25 && total == 10;
  return inner_total + total;
}
