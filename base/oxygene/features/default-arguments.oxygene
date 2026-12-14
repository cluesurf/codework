namespace DefaultArgsDemo;

method Greet(name: String; punctuation: String := '!'): String;
begin
  exit $"Hello, {name}{punctuation}";
end;

method Run: tuple of (String, String);
begin
  exit (Greet('Ada'), Greet('Ada', '?'));
end;

end.
