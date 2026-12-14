// Format deterministically with Free Pascal's ptop formatter:
// ptop formatter.pas formatter.pas
{$mode objfpc}{$H+}
program FormatterDemo;

function Greet(const Name: string): string;
begin
  Result := 'Hello, ' + Name + '!';
end;

begin
  WriteLn(Greet('Ada'));
end.
