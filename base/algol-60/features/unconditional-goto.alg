begin
  Boolean procedure process(ok1, ok2);
    value ok1, ok2; Boolean ok1, ok2;
  begin
    Boolean cleaned;
    cleaned := false;
    if not ok1 then go to cleanup;
    if not ok2 then go to cleanup;
  cleanup:
    cleaned := true;
    process := cleaned
  end;

  if process(true, false) then outstring(1, "cleaned")
end
