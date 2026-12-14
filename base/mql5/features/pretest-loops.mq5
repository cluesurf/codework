int Halvings(int n) {
   int count = 0;
   while (n > 1) {
      n /= 2;
      count++;
   }
   return count;
}

void OnStart() {
   Print(Halvings(1), " ", Halvings(16));
}
