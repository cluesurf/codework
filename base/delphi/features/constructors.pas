program ConstructorsDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TRectangle = class
  private
    FWidth, FHeight, FArea: Double;
  public
    constructor Create(AWidth, AHeight: Double);
    property Width: Double read FWidth;
    property Height: Double read FHeight;
    property Area: Double read FArea;
  end;

constructor TRectangle.Create(AWidth, AHeight: Double);
begin
  if (AWidth <= 0) or (AHeight <= 0) then
    raise EArgumentOutOfRangeException.Create('Width and height must be positive');
  FWidth := AWidth;
  FHeight := AHeight;
  FArea := AWidth * AHeight;
end;

var
  Rect: TRectangle;
begin
  Rect := TRectangle.Create(3, 6);
  try
    WriteLn(Rect.Width:0:0, 'x', Rect.Height:0:0, '=', Rect.Area:0:0);
  finally
    Rect.Free;
  end;
  try
    TRectangle.Create(-1, 4).Free;
  except
    on E: EArgumentOutOfRangeException do
      WriteLn('rejected: ', E.Message);
  end;
end.
