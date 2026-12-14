{$mode objfpc}{$H+}
program FloorDivision;

uses
  Math;

function FloorDiv(Dividend, Divisor: Integer): Integer;
begin
  Result := Floor(Dividend / Divisor);
end;

begin
  WriteLn('floor(7, 2)     = ', FloorDiv(7, 2));
  WriteLn('floor(-7, 2)    = ', FloorDiv(-7, 2));
  WriteLn('floor(-7, -2)   = ', FloorDiv(-7, -2));
  WriteLn('trunc(-7 div 2) = ', -7 div 2);
end.
