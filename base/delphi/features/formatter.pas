// Format source files deterministically with the RAD Studio Formatter CLI:
// Formatter.exe -d FormatterDemo.pas
program FormatterDemo;

{$APPTYPE CONSOLE}

function Greet(const Name: string): string;
begin
  Result := 'Hello, ' + Name + '!';
end;

begin
  WriteLn(Greet('Ada'));
end.
