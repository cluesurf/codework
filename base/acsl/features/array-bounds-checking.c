/*@ requires \valid_read(nums + (0 .. 2));
  @ requires 0 <= index < 3;
  @ assigns \nothing;
  @ ensures \result == nums[index];
  @*/
int read_at(const int nums[3], int index) {
  return nums[index];
}
/*@ assigns \nothing;
  @ ensures \result == 30;
  @*/
int test_bounds(void) {
  const int nums[3] = { 10, 20, 30 };
  return read_at(nums, 2);
}
