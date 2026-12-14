// Build target GreetCli directly via Delphi's integrated MSBuild .dproj configuration:
// msbuild GreetCli.dproj /t:Build /p:Config=Release /p:Platform=Win64
program GreetCli;

{$APPTYPE CONSOLE}

function Greet(const Name: string): string;
begin
  Result := 'Hello, ' + Name + '!';
end;

begin
  WriteLn(Greet('Ada'));
end.
