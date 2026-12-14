program ConditionalStatements;

procedure RecordSign(n: Integer; var log: string);
begin
  if n > 0 then
    log := log + 'pos '
  else if n = 0 then
    log := log + 'zero '
  else
    log := log + 'neg ';
end;

var
  log: string;
begin
  log := '';
  RecordSign(4, log);
  RecordSign(0, log);
  RecordSign(-2, log);
  WriteLn(log);
end.
