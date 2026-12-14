main() {
  extrn printf;
  auto temp, tier;
  temp = 22;
  tier = temp >= 30 ? "hot" : (temp >= 15 ? "mild" : "cold");
  printf("%s*n", tier);
}
