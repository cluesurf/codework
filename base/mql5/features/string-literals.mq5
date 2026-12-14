void OnStart() {
   string greeting = "Hello, \"world\"\n";
   int len = StringLen(greeting);
   ushort lastChar = StringGetCharacter(greeting, len - 1);
   Print("length=", len, " endsWithLF=", lastChar == '\n');
}
