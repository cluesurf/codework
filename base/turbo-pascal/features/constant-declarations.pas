program ConstantDeclarations;
const
  MaxRetries = 3;

function TotalAttempts(extra: Integer): Integer;
begin
  TotalAttempts := MaxRetries + extra;
end;

begin
  WriteLn(TotalAttempts(2)); { 5 }
end.
