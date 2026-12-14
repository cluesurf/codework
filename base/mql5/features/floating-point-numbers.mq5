double CircleArea(double radius) {
   return 3.141592653589793 * radius * radius;
}

void OnStart() {
   double zero = 0.0;
   double inf = 1.0 / zero;
   double nanVal = 0.0 / zero;
   Print(CircleArea(2.5), " inf=", inf, " nanNeq=", nanVal != nanVal);
}
