program UnconditionalGoto;

function Process(ok1, ok2: Boolean): Boolean;
label
  Cleanup;
var
  succeeded: Boolean;
begin
  succeeded := False;
  if not ok1 then goto Cleanup;
  if not ok2 then goto Cleanup;
  succeeded := True;
Cleanup:
  WriteLn('cleanup');
  Process := succeeded;
end;

begin
  WriteLn(Process(True, False));
end.
