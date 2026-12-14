namespace StringLiteralsDemo;

method CheckGreeting: Boolean;
begin
  var greeting: String := "Hello, \"world\"\n";
  exit greeting.Contains('"world"') and greeting.EndsWith(#10);
end;

end.
