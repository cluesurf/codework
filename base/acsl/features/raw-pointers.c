/*@ assigns \nothing;
  @ ensures \result == 25;
  @*/
int mutate_through_pointer(void) {
  int count = 10;
  int *ptr = &count;
  //@ assert \valid(ptr);
  *ptr = 25;
  //@ assert count == 25;
  return count;
}
