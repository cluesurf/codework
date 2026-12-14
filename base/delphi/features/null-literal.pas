program NullLiteral;

{$APPTYPE CONSOLE}

type
  INickname = interface
    function Value: string;
  end;

  TNickname = class(TInterfacedObject, INickname)
  private
    FValue: string;
  public
    constructor Create(const AValue: string);
    function Value: string;
  end;

constructor TNickname.Create(const AValue: string);
begin
  inherited Create;
  FValue := AValue;
end;

function TNickname.Value: string;
begin
  Result := FValue;
end;

function DisplayName(const Nickname: INickname): string;
begin
  if Nickname = nil then
    Result := 'guest'
  else
    Result := Nickname.Value;
end;

var
  Nickname: INickname;
begin
  Nickname := nil;
  WriteLn(DisplayName(Nickname));
  WriteLn(DisplayName(TNickname.Create('Ada')));
end.
