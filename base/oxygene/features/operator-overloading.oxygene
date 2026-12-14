namespace OperatorDemo;

type
  Vec2 = public record
  public
    X, Y: Integer;
    constructor(aX, aY: Integer);
    begin
      X := aX;
      Y := aY;
    end;
    class operator Add(a, b: Vec2): Vec2;
    begin
      exit new Vec2(a.X + b.X, a.Y + b.Y);
    end;
  end;

method Run: Vec2;
begin
  exit new Vec2(1, 2) + new Vec2(3, 4);
end;

end.
