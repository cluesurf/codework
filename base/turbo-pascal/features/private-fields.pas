unit SecretCounterUnit;
interface
type
  TSecretCounter = object
    constructor Init;
    function Next: Integer;
  private
    FCount: Integer;
  end;
implementation
constructor TSecretCounter.Init;
begin
  FCount := 0;
end;
function TSecretCounter.Next: Integer;
begin
  Inc(FCount);
  Next := FCount;
end;
end.
