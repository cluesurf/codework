{$mode objfpc}{$H+}
program OperatorOverloading;

type
  TVec2 = record
    X: Double;
    Y: Double;
  end;

function MakeVec2(X, Y: Double): TVec2;
begin
  Result.X := X;
  Result.Y := Y;
end;

operator + (const Left, Right: TVec2): TVec2;
begin
  Result.X := Left.X + Right.X;
  Result.Y := Left.Y + Right.Y;
end;

var
  Total: TVec2;
begin
  Total := MakeVec2(1, 2) + MakeVec2(3, 4);
  WriteLn('Vec2(', Total.X:0:0, ', ', Total.Y:0:0, ')');
end.
