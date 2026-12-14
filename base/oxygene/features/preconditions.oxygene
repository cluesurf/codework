namespace PreconditionsDemo;

method SafeDiv(a, b: Integer): Integer;
require
  b <> 0;
begin
  exit a div b;
end;

method GuardedDiv(a, b: Integer): Integer;
begin
  if b <> 0 then
    exit SafeDiv(a, b);
  exit 0;
end;

end.
