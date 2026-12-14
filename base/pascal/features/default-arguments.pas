{$mode objfpc}{$H+}
program DefaultArguments;

function Greet(const Name: string; const Punctuation: string = '!'): string;
begin
  Result := 'Hello, ' + Name + Punctuation;
end;

begin
  WriteLn(Greet('Ada'));
  WriteLn(Greet('Ada', '?'));
end.
