string classify_temp(int temp) {
  string tier = (temp >= 30) ? "hot" : ((temp >= 15) ? "mild" : "cold");
  return tier;
}
