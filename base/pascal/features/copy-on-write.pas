{$mode objfpc}{$H+}
program CopyOnWrite;

uses
  SysUtils;

var
  Original, Cloned: AnsiString;
  SharedBefore, SharedAfter: Boolean;
begin
  Original := IntToStr(10) + ', 20, 30';
  Cloned := Original;
  SharedBefore := Pointer(Original) = Pointer(Cloned);

  Cloned[1] := '9';
  Cloned[2] := '9';
  SharedAfter := Pointer(Original) = Pointer(Cloned);

  WriteLn('shared before=', SharedBefore, ' after=', SharedAfter);
  WriteLn('original=[', Original, ']');
  WriteLn('copy=[', Cloned, ']');
end.
