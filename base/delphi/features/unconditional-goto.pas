program UnconditionalGoto;

{$APPTYPE CONSOLE}

function Process(Ok1, Ok2: Boolean): string;
label
  Cleanup;
begin
  if not Ok1 then
  begin
    Result := 'err1';
    goto Cleanup;
  end;
  if not Ok2 then
  begin
    Result := 'err2';
    goto Cleanup;
  end;
  Result := 'ok';
Cleanup:
  Result := Result + '+cleaned';
end;

begin
  WriteLn(Process(True, True));
  WriteLn(Process(False, True));
end.
