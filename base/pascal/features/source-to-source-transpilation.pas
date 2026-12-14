// Transpile typed Pascal to readable JavaScript via pas2js:
// pas2js -Tnodejs source-to-source-transpilation.pas && node source-to-source-transpilation.js
{$mode objfpc}{$H+}
program SourceToSourceTranspilation;

function Greet(const Name: string): string;
begin
  Result := 'Hello, ' + Name + '!';
end;

begin
  WriteLn(Greet('Ada'));
end.
