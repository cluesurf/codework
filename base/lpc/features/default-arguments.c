varargs string greet(string name, string punctuation) {
  if (!punctuation) {
    punctuation = "!";
  }
  return "Hello, " + name + punctuation;
}

string *run_greetings() {
  return ({ greet("Ada"), greet("Ada", "?") });
}
