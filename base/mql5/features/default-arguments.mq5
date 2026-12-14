string Greet(string name, string punctuation = "!") {
   return "Hello, " + name + punctuation;
}

void OnStart() {
   Print(Greet("Ada"));
   Print(Greet("Ada", "?"));
}
