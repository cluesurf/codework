bool endsWithLf = false;

init {
  printf("Hello, \"world\"\n");
  c_code {
    const char *greeting = "Hello, \"world\"\n";
    now.endsWithLf = (greeting[14] == '\n');
  };
  assert(endsWithLf == true)
}
