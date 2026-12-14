/*@ assigns \nothing;
  @ ensures \result == 7;
  @*/
int increment_demo(void) {
  int counter = 5;
  int before = counter++;
  int after = ++counter;
  //@ assert before == 5 && after == 7 && counter == 7;
  return counter;
}
