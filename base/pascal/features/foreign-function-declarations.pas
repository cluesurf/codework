{$mode objfpc}{$H+}
program ForeignFunctionDeclarations;

uses
  CTypes;

function CAbs(Value: cint): cint; cdecl;
  external {$IFDEF WINDOWS}'msvcrt'{$ELSE}'c'{$ENDIF} name 'abs';

begin
  WriteLn(CAbs(-42));
  WriteLn(CAbs(17));
end.
