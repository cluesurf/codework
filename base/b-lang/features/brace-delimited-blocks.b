clamp(value, low, high) {
  if (value < low) {
    return(low);
  }
  if (value > high) {
    return(high);
  }
  return(value);
}

main() {
  extrn printf;
  printf("%d %d %d*n", clamp(2, 5, 10), clamp(7, 5, 10), clamp(15, 5, 10));
}
