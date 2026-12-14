{$mode objfpc}{$H+}
program ConstructorsDemo;

uses
  SysUtils;

type
  TRectangle = class
  public
    Width, Height, Area: Integer;
    constructor Create(AWidth, AHeight: Integer);
  end;

constructor TRectangle.Create(AWidth, AHeight: Integer);
begin
  if (AWidth <= 0) or (AHeight <= 0) then
    raise Exception.Create('Dimensions must be positive');
  Width := AWidth;
  Height := AHeight;
  Area := AWidth * AHeight;
end;

var
  Rectangle: TRectangle;
begin
  Rectangle := TRectangle.Create(3, 6);
  try
    WriteLn(Rectangle.Width, ', ', Rectangle.Height, ', ', Rectangle.Area);
  finally
    Rectangle.Free;
  end;
end.
