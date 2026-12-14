{$mode objfpc}{$H+}{$codepage utf8}
program CharacterLiterals;

var
  Letter: WideChar;
  Omega: WideChar;
begin
  Letter := 'A';
  Omega := #$03A9;
  WriteLn(Ord(Letter));
  WriteLn(Ord(Omega));
end.
