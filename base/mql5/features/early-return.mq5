int FirstEven(const int &nums[]) {
   for (int i = 0; i < ArraySize(nums); i++) {
      if (nums[i] % 2 == 0) {
         return nums[i];
      }
   }
   return -1;
}

void OnStart() {
   int nums[] = {3, 7, 10, 14};
   Print(FirstEven(nums));
}
