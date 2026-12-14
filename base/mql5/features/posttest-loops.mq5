int CountDigits(int n) {
   int digits = 0;
   do {
      n /= 10;
      digits++;
   } while (n != 0);
   return digits;
}

void OnStart() {
   Print(CountDigits(0), " ", CountDigits(4096));
}
