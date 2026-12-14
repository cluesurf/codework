string Describe(int value) {
   return "int: " + IntegerToString(value);
}

string Describe(string value) {
   return "text: " + value;
}

string Describe(int first, int second) {
   return "pair: " + IntegerToString(first + second);
}

void OnStart() {
   Print(Describe(7), " | ", Describe("ok"), " | ", Describe(3, 4));
}
