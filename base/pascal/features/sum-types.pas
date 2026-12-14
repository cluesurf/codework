{$mode objfpc}{$H+}
program SumTypes;

type
  TShapeKind = (skCircle, skRectangle);

  TShape = record
    case Kind: TShapeKind of
      skCircle: (Radius: Double);
      skRectangle: (Width, Height: Double);
  end;

function Area(const Shape: TShape): Double;
begin
  case Shape.Kind of
    skCircle: Result := Pi * Shape.Radius * Shape.Radius;
    skRectangle: Result := Shape.Width * Shape.Height;
  end;
end;

var
  Circle, Rectangle: TShape;
begin
  Circle.Kind := skCircle;
  Circle.Radius := 2.0;
  Rectangle.Kind := skRectangle;
  Rectangle.Width := 3.0;
  Rectangle.Height := 4.0;
  WriteLn(Area(Circle):0:5);
  WriteLn(Area(Rectangle):0:1);
end.
