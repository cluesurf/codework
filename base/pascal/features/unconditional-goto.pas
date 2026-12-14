{$mode objfpc}{$H+}{$goto on}
program UnconditionalGoto;

function Process(Ok1, Ok2: Boolean): string;
label
  Cleanup;
var
  Status: string;
begin
  Status := 'ok';
  if not Ok1 then
  begin
    Status := 'err1';
    goto Cleanup;
  end;
  if not Ok2 then
  begin
    Status := 'err2';
    goto Cleanup;
  end;

Cleanup:
  Result := Status + '+cleaned';
end;

begin
  WriteLn(Process(True, True));
  WriteLn(Process(False, True));
end.
