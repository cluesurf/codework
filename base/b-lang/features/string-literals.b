main() {
  extrn char, printf;
  auto greeting, last;
  /* Bell Labs B uses * as the string escape prefix */
  greeting = "Hello, *"world*"*n";
  last = char(greeting, 14);
  printf("%s", greeting);
  printf("last=%d*n", last);
}
