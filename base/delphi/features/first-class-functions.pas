program FirstClassFunctions;

{$APPTYPE CONSOLE}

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
  Operation: TIntOperation;
begin
  Result := Initial;
  for Operation in Operations do
    Result := Operation(Result);
end;

const
  Pipeline: array[0..1] of TIntOperation = (AddOne, Square);

begin
  WriteLn(ApplyAll(Pipeline, 3));
end.
