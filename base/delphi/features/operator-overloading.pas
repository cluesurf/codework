program OperatorOverloading;

{$APPTYPE CONSOLE}

type
  TVec2 = record
    X, Y: Double;
    constructor Create(AX, AY: Double);
    class operator Add(const Left, Right: TVec2): TVec2;
  end;

constructor TVec2.Create(AX, AY: Double);
begin
  X := AX;
  Y := AY;
end;

class operator TVec2.Add(const Left, Right: TVec2): TVec2;
begin
  Result := TVec2.Create(Left.X + Right.X, Left.Y + Right.Y);
end;

var
  Total: TVec2;
begin
  Total := TVec2.Create(1, 2) + TVec2.Create(3, 4);
  WriteLn('Vec2(', Total.X:0:0, ', ', Total.Y:0:0, ')');
end.
