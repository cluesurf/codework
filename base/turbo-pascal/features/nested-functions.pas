program NestedFunctions;

function Hypotenuse(width, height: Real): Real;
  function Square(value: Real): Real;
  begin
    Square := value * value;
  end;
begin
  Hypotenuse := Sqrt(Square(width) + Square(height));
end;

begin
  WriteLn(Hypotenuse(3.0, 4.0):0:1); { 5.0 }
end.
