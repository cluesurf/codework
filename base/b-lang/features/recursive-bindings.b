factorial(n) {
  if (n <= 1)
    return(1);
  return(n * factorial(n - 1));
}

main() {
  extrn printf;
  printf("%d*n", factorial(5));
}
