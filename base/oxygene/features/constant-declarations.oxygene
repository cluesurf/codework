namespace ConstantsDemo;

const
  MAX_RETRIES = 3;

method TotalAttempts(extra: Integer): Integer;
begin
  exit MAX_RETRIES + extra;
end;

method Run: Integer;
begin
  exit TotalAttempts(2);
end;

end.
