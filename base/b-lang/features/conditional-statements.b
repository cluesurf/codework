record_sign(n, log, pos) {
  if (n > 0) {
    log[pos] = "pos";
  } else if (n == 0) {
    log[pos] = "zero";
  } else {
    log[pos] = "neg";
  }
  return(pos + 1);
}

main() {
  extrn printf;
  auto log 2, p;
  p = record_sign(4, log, 0);
  p = record_sign(0, log, p);
  record_sign(-2, log, p);
  printf("%s %s %s*n", log[0], log[1], log[2]);
}
