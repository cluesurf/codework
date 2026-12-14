String temperatureTier(int temp) {
  final String tier = (temp >= 30) ? "hot" : (temp >= 15) ? "mild" : "cold";
  return tier;
}
