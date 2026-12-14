program PrivateFields;

{$APPTYPE CONSOLE}

type
  TSecretCounter = class
  strict private
    FCount: Integer;
  public
    function Next: Integer;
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
    // WriteLn(Counter.FCount); // Compile error: Cannot access private symbol FCount
  finally
    Counter.Free;
  end;
end.
