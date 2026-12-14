program HigherOrderFunctions;

{$APPTYPE CONSOLE}

type
  TIntTransform = reference to function(Value: Integer): Integer;

function ApplyTwice(const Transform: TIntTransform; Value: Integer): Integer;
begin
  Result := Transform(Transform(Value));
end;

begin
  WriteLn(ApplyTwice(function(X: Integer): Integer begin Result := X + 3; end, 4));
  WriteLn(ApplyTwice(function(X: Integer): Integer begin Result := X * 2; end, 3));
end.
