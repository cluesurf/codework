{$mode objfpc}{$H+}
program StringLiterals;

const
  Greeting = 'Hello, "world"'#10;

begin
  Write(Greeting);
  WriteLn(Length(Greeting));
end.
