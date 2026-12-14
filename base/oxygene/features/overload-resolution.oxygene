namespace OverloadDemo;

method Describe(value: Integer): String;
begin
  exit $"int: {value}";
end;

method Describe(value: String): String;
begin
  exit $"text: {value}";
end;

method Describe(first, second: Integer): String;
begin
  exit $"pair: {first + second}";
end;

method Run: tuple of (String, String, String);
begin
  exit (Describe(7), Describe('ok'), Describe(2, 5));
end;

end.
