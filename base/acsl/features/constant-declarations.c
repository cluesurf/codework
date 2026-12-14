enum { MAX_RETRIES = 3 };
/*@ logic integer MAX_RETRIES_SPEC = 3;
  @*/
/*@ requires 0 <= extra <= 100;
  @ assigns \nothing;
  @ ensures \result == MAX_RETRIES_SPEC + extra;
  @*/
int total_attempts(int extra) {
  return MAX_RETRIES + extra;
}
