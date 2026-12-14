int ReadAt(const int &nums[], int index) {
   // MQL5 performs automatic bounds checks and halts with 'array out of range'
   return nums[index];
}

void OnStart() {
   int nums[] = {10, 20, 30};
   Print(ReadAt(nums, 2));
   // ReadAt(nums, 5) triggers runtime critical error: array out of range
}
