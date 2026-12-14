init {
  int ends_with_lf = 0;
  printf("Hello, \"world\"\n");
  c_code {
    const char *greeting = "Hello, \"world\"\n";
    Pinit->ends_with_lf = (greeting[14] == '\n');
  };
  assert(ends_with_lf == 1);
}
