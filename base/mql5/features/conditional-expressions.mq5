void OnStart() {
   int temp = 22;
   const string tier = (temp >= 30) ? "hot" : ((temp >= 15) ? "mild" : "cold");
   Print(tier);
}
