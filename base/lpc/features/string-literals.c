int check_greeting() {
  string greeting = "Hello, \"world\"\n";
  return strlen(greeting) > 0 && greeting[<1] == '\n';
}
