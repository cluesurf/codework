namespace ConstructorsDemo;

type
  Rectangle = public class
  public
    readonly Width, Height, Area: Integer;
    constructor(aWidth, aHeight: Integer);
    begin
      if (aWidth <= 0) or (aHeight <= 0) then
        raise new ArgumentException('Dimensions must be positive');
      Width := aWidth;
      Height := aHeight;
      Area := aWidth * aHeight;
    end;
  end;

method Run: Integer;
begin
  var rect := new Rectangle(3, 6);
  exit rect.Area;
end;

end.
