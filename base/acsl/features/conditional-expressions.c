/*@ logic integer tier_code(integer t) =
  @   (t >= 30) ? 2 : ((t >= 15) ? 1 : 0);
  @*/
/*@ assigns \nothing;
  @ ensures \valid_read(\result);
  @*/
const char *classify_temp(int temp) {
  const char *const tier =
    (temp >= 30) ? "hot" : (temp >= 15) ? "mild" : "cold";
  return tier;
}
