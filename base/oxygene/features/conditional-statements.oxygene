namespace ConditionalStmtDemo;

uses
  System.Collections.Generic;

method RecordSign(n: Integer; log: List<String>);
begin
  if n > 0 then
    log.Add('pos')
  else if n = 0 then
    log.Add('zero')
  else
    log.Add('neg');
end;

end.
