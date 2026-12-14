pickLabel(flag) {
  if (flag) {
    auto label;
    label = "active";
  } else {
    label = "idle";
  }
  /* B auto declarations are visible across the entire function */
  return(label);
}

main() {
  extrn printf;
  printf("%s*n", pickLabel(1));
}
