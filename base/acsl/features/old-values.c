typedef struct { int value; } Counter;
/*@ requires \valid(counter);
  @ assigns counter->value;
  @ ensures counter->value == \old(counter->value) + delta;
  @*/
void bump(Counter *counter, int delta) {
  counter->value += delta;
}
