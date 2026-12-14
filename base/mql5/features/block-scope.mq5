void OnStart() {
   int total = 10;
   int innerTotal = 0;
   {
      int total = 25;
      innerTotal = total;
   }
   Print("inner=", innerTotal, " outer=", total);
}
