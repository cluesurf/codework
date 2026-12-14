halvings(n) {
  auto steps;
  steps = 0;
  while (n > 1) {
    n = n / 2;
    steps++;
  }
  return(steps);
}

main() {
  extrn printf;
  printf("%d %d*n", halvings(1), halvings(16));
}
