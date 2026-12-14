program StringLiterals;
var
  greeting: string;
begin
  greeting := 'Hello, "world"'#10;
  WriteLn(Length(greeting));
  WriteLn(Ord(greeting[Length(greeting)]) = 10);
end.
