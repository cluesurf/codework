program RuntimeAnnotations;

{$APPTYPE CONSOLE}

uses
  System.Rtti;

type
  RouteAttribute = class(TCustomAttribute)
  private
    FPath: string;
  public
    constructor Create(const APath: string);
    property Path: string read FPath;
  end;

  TApiController = class
  public
    [Route('/health')]
    procedure HealthCheck;
  end;

constructor RouteAttribute.Create(const APath: string);
begin
  FPath := APath;
end;

procedure TApiController.HealthCheck;
begin
end;

var
  Context: TRttiContext;
  Method: TRttiMethod;
  Attr: TCustomAttribute;
begin
  Context := TRttiContext.Create;
  try
    Method := Context.GetType(TApiController).GetMethod('HealthCheck');
    for Attr in Method.GetAttributes do
      if Attr is RouteAttribute then
        WriteLn(RouteAttribute(Attr).Path);
  finally
    Context.Free;
  end;
end.
