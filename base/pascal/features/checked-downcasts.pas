{$mode objfpc}{$H+}
program CheckedDowncasts;

type
  TTextBox = class
  public
    Content: string;
  end;

  TIntBox = class
  public
    Number: Integer;
  end;

function StringLengthOrMinusOne(Value: TObject): Integer;
begin
  if Value is TTextBox then
    Result := Length((Value as TTextBox).Content)
  else
    Result := -1;
end;

var
  First: TTextBox;
  Second: TIntBox;
begin
  First := TTextBox.Create;
  First.Content := 'hello';
  Second := TIntBox.Create;
  Second.Number := 42;
  try
    WriteLn(StringLengthOrMinusOne(First));
    WriteLn(StringLengthOrMinusOne(Second));
  finally
    First.Free;
    Second.Free;
  end;
end.
