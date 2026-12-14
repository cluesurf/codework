program CheckedDowncasts;

{$APPTYPE CONSOLE}

type
  TStringBox = class
    Value: string;
    constructor Create(const AValue: string);
  end;

  TIntegerBox = class
    Value: Integer;
    constructor Create(AValue: Integer);
  end;

constructor TStringBox.Create(const AValue: string);
begin
  Value := AValue;
end;

constructor TIntegerBox.Create(AValue: Integer);
begin
  Value := AValue;
end;

function StringLengthOrMinusOne(Value: TObject): Integer;
begin
  if Value is TStringBox then
    Result := Length((Value as TStringBox).Value)
  else
    Result := -1;
end;

var
  TextBox, NumberBox: TObject;
begin
  TextBox := TStringBox.Create('hello');
  NumberBox := TIntegerBox.Create(42);
  try
    WriteLn(StringLengthOrMinusOne(TextBox));
    WriteLn(StringLengthOrMinusOne(NumberBox));
  finally
    TextBox.Free;
    NumberBox.Free;
  end;
end.
