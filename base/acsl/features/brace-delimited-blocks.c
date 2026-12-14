/*@ requires low <= high;
  @ assigns \nothing;
  @ ensures low <= \result <= high;
  @ ensures value < low ==> \result == low;
  @ ensures value > high ==> \result == high;
  @*/
int clamp(int value, int low, int high) {
  if (value < low) {
    return low;
  }
  if (value > high) {
    return high;
  }
  return value;
}
