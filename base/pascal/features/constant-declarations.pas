{$mode objfpc}{$H+}
program ConstantDeclarations;

const
  MAX_RETRIES = 3;

function TotalAttempts(Extra: Integer): Integer;
begin
  Result := MAX_RETRIES + Extra;
end;

begin
  WriteLn(TotalAttempts(2));
end.
