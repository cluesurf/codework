first_even(nums, len) {
  auto i;
  i = 0;
  while (i < len) {
    if (nums[i] % 2 == 0)
      return(nums[i]);
    i++;
  }
  return(-1);
}

main() {
  extrn printf;
  auto nums 3;
  nums[0] = 3; nums[1] = 7; nums[2] = 8; nums[3] = 10;
  printf("%d*n", first_even(nums, 4));
}
