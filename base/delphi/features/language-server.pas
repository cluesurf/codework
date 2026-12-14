// DelphiLSP provides hover types and go-to-definition across RAD Studio and LSP clients:
// hover on Greet -> function Greet(const Name: string): string;
program LanguageServer;

{$APPTYPE CONSOLE}

function Greet(const Name: string): string;
begin
  Result := 'Hello, ' + Name + '!';
end;

begin
  WriteLn(Greet('Ada'));
end.
