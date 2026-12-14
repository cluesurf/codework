namespace AbstractDemo;

type
  Shape = public abstract class
  public
    method Area: Double; abstract;
    method Summary: String; begin exit $"area={Area:F1}"; end;
  end;

  Rectangle = public class(Shape)
  public
    property Width, Height: Double;
    constructor(w, h: Double); begin Width := w; Height := h; end;
    method Area: Double; override; begin exit Width * Height; end;
  end;

method Run: String;
begin
  exit new Rectangle(4.0, 5.0).Summary;
end;

end.
