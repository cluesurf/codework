program AbstractMethods;

{$APPTYPE CONSOLE}
{$WARN CONSTRUCTING_ABSTRACT ERROR}

uses
  System.SysUtils;

type
  TShape = class abstract
  public
    function Area: Double; virtual; abstract;
    function Summary: string;
  end;

  TRectangle = class(TShape)
  private
    FWidth, FHeight: Double;
  public
    constructor Create(AWidth, AHeight: Double);
    function Area: Double; override;
  end;

function TShape.Summary: string;
begin
  Result := Format('area=%.1f', [Area]);
end;

constructor TRectangle.Create(AWidth, AHeight: Double);
begin
  FWidth := AWidth;
  FHeight := AHeight;
end;

function TRectangle.Area: Double;
begin
  Result := FWidth * FHeight;
end;

var
  Shape: TShape;
begin
  Shape := TRectangle.Create(4.0, 5.0);
  try
    WriteLn(Shape.Summary);
  finally
    Shape.Free;
  end;
end.
