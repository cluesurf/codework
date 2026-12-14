program ConstructorsDemo;
type
  PRectangle = ^TRectangle;
  TRectangle = object
    Width, Height, Area: Integer;
    constructor Init(w, h: Integer);
  end;

constructor TRectangle.Init(w, h: Integer);
begin
  if (w <= 0) or (h <= 0) then Fail;
  Width := w; Height := h; Area := w * h;
end;

var
  good, bad: PRectangle;
begin
  good := New(PRectangle, Init(3, 6));
  bad := New(PRectangle, Init(-1, 4));
  WriteLn(good^.Area, ' ', bad = nil); { 18 True }
  Dispose(good);
end.
