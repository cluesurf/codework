// Escaped double quotes and a trailing line feed inside a string literal
greeting = "Hello, \"world\"\n";
has_quote = greeting[7] == "\"";
ends_with_lf = greeting[len(greeting) - 1] == "\n";

echo(greeting, len(greeting), has_quote, ends_with_lf);
