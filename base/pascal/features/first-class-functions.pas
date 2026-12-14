{$mode objfpc}{$H+}
program FirstClassFunctions;

type
  TIntOperation = function(Value: Integer): Integer;

function AddOne(Value: Integer): Integer;
begin
  Result := Value + 1;
end;

function Square(Value: Integer): Integer;
begin
  Result := Value * Value;
end;

function ApplyAll(const Operations: array of TIntOperation; Initial: Integer): Integer;
var
  Index: Integer;
begin
  Result := Initial;
  for Index := Low(Operations) to High(Operations) do
    Result := Operations[Index](Result);
end;

var
  Pipeline: array[0..1] of TIntOperation;
begin
  Pipeline[0] := @AddOne;
  Pipeline[1] := @Square;
  WriteLn(ApplyAll(Pipeline, 3));
end.
