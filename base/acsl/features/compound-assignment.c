static int call_counter = 0;
/*@ assigns call_counter;
  @ ensures call_counter == \old(call_counter) + 1 && \result == 1;
  @*/
int get_index(void) {
  call_counter += 1;
  return 1;
}
/*@ requires \valid(counts + (0 .. 3));
  @ assigns counts[0 .. 3], call_counter;
  @ ensures counts[1] == \old(counts[1]) + 5;
  @ ensures call_counter == \old(call_counter) + 1;
  @*/
void bump_slot(int counts[4]) {
  counts[get_index()] += 5;
}
