template<typename T>
T FirstOrDefault(const T &items[], T fallback) {
   if (ArraySize(items) > 0) {
      return items[0];
   }
   return fallback;
}

void OnStart() {
   int nums[] = {10, 20};
   string empty[];
   Print(FirstOrDefault(nums, 0), " / ", FirstOrDefault(empty, "none"));
}
