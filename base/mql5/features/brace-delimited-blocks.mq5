int Clamp(int value, int low, int high) {
   if (value < low) {
      return low;
   }
   if (value > high) {
      return high;
   }
   return value;
}

void OnStart() {
   Print(Clamp(-5, 0, 10), " ", Clamp(4, 0, 10), " ", Clamp(25, 0, 10));
}
