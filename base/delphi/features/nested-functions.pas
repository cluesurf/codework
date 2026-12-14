program NestedFunctions;

{$APPTYPE CONSOLE}

function Hypotenuse(Width, Height: Double): Double;
  function Square(Value: Double): Double;
  begin
    Result := Value * Value;
  end;
begin
  Result := Sqrt(Square(Width) + Square(Height));
end;

begin
  WriteLn(Hypotenuse(3.0, 4.0):0:1);
  WriteLn(Hypotenuse(5.0, 12.0):0:1);
end.
