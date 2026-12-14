{$mode objfpc}{$H+}
program HigherOrderFunctions;

type
  TIntTransform = function(Value: Integer): Integer;

function AddThree(Value: Integer): Integer;
begin
  Result := Value + 3;
end;

function DoubleIt(Value: Integer): Integer;
begin
  Result := Value * 2;
end;

function ApplyTwice(Transform: TIntTransform; Value: Integer): Integer;
begin
  Result := Transform(Transform(Value));
end;

begin
  WriteLn(ApplyTwice(@AddThree, 4));
  WriteLn(ApplyTwice(@DoubleIt, 3));
end.
