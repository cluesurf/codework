// Free Pascal Language Server (pasls) provides hover types and go-to-definition:
// hover on Greet -> function Greet(const Name: string): string;
{$mode objfpc}{$H+}
program LanguageServer;

function Greet(const Name: string): string;
begin
  Result := 'Hello, ' + Name + '!';
end;

begin
  WriteLn(Greet('Ada'));
end.
