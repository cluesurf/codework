permissions(role, out) {
  auto k;
  k = 0;
  switch role {
    case 'a':
      out[k++] = "delete";
    case 'e':
      out[k++] = "write";
    case 'v':
      out[k++] = "read";
  }
  return(k);
}

main() {
  extrn printf;
  auto out 2, n;
  n = permissions('a', out);
  printf("%d: %s %s %s*n", n, out[0], out[1], out[2]);
}
