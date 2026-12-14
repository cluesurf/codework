{$mode objfpc}{$H+}
program PrivateFields;

type
  TSecretCounter = class
  strict private
    FCount: Integer;
  public
    constructor Create;
    function Next: Integer;
  end;

constructor TSecretCounter.Create;
begin
  FCount := 0;
end;

function TSecretCounter.Next: Integer;
begin
  Inc(FCount);
  Result := FCount;
end;

var
  Counter: TSecretCounter;
begin
  Counter := TSecretCounter.Create;
  try
    WriteLn(Counter.Next);
    WriteLn(Counter.Next);
    // WriteLn(Counter.FCount); // Compile error: strict private field
  finally
    Counter.Free;
  end;
end.
