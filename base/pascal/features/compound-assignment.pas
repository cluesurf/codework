{$mode objfpc}{$H+}{$coperators on}
program CompoundAssignment;

type
  TIndexGetter = function: Integer;

var
  CallCounter: Integer = 0;

function GetIndex: Integer;
begin
  Inc(CallCounter);
  Result := 1;
end;

procedure BumpSlot(var Counts: array of Integer; IndexGetter: TIndexGetter);
begin
  Counts[IndexGetter()] += 5;
end;

var
  Counts: array[0..1] of Integer = (10, 20);
begin
  BumpSlot(Counts, @GetIndex);
  WriteLn(Counts[0], ', ', Counts[1], ' calls=', CallCounter);
end.
