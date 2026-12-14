program StringLiterals;

{$APPTYPE CONSOLE}

const
  Greeting = 'Hello, "world"'#10;

begin
  Write(Greeting);
  WriteLn(Length(Greeting));
end.
