program IteratorsDemo;

{$APPTYPE CONSOLE}

type
  TOddSquareEnumerator = record
  private
    FValues: TArray<Integer>;
    FIndex: Integer;
  public
    constructor Create(const AValues: TArray<Integer>);
    function MoveNext: Boolean;
    function GetCurrent: Integer;
    property Current: Integer read GetCurrent;
  end;

  TOddSquares = record
  private
    FValues: TArray<Integer>;
  public
    constructor Create(const AValues: TArray<Integer>);
    function GetEnumerator: TOddSquareEnumerator;
  end;

constructor TOddSquareEnumerator.Create(const AValues: TArray<Integer>);
begin
  FValues := AValues;
  FIndex := -1;
end;

function TOddSquareEnumerator.MoveNext: Boolean;
begin
  Inc(FIndex);
  while (FIndex < Length(FValues)) and ((FValues[FIndex] mod 2) = 0) do
    Inc(FIndex);
  Result := FIndex < Length(FValues);
end;

function TOddSquareEnumerator.GetCurrent: Integer;
begin
  Result := FValues[FIndex] * FValues[FIndex];
end;

constructor TOddSquares.Create(const AValues: TArray<Integer>);
begin
  FValues := AValues;
end;

function TOddSquares.GetEnumerator: TOddSquareEnumerator;
begin
  Result := TOddSquareEnumerator.Create(FValues);
end;

function OddSquareSum(const Values: TArray<Integer>): Integer;
var
  Squared: Integer;
begin
  Result := 0;
  for Squared in TOddSquares.Create(Values) do
    Inc(Result, Squared);
end;

begin
  WriteLn(OddSquareSum([1, 2, 3, 4, 5]));
end.
