int SumPositives() {
   int items[] = {3, -1, 4, -2, 5};
   int total = 0;
   for (int i = 0; i < ArraySize(items); i++) {
      if (items[i] < 0) {
         continue;
      }
      total += items[i];
   }
   return total;
}

void OnStart() {
   Print(SumPositives());
}
