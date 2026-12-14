// Run with E-ACSL runtime trapping: e-acsl-gcc.sh -c -O2 bounds.c
/*@ requires \valid_read(items + (0 .. 2));
  @ requires 0 <= index < 3;
  @ assigns \nothing;
  @ ensures \result == items[index];
  @*/
int read_element(const int items[3], int index) {
  return items[index];
}
