model StringLiteralDemo
  constant String greeting = "Hello, \"world\"\n";
  Integer length = Modelica.Utilities.Strings.length(greeting);
  String lastChar = Modelica.Utilities.Strings.substring(greeting, length, length);
  Boolean endsWithNewline = (lastChar == "\n");
end StringLiteralDemo;
