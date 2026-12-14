namespace FinallyDemo;

uses
  System.Collections.Generic;

method RunWithCleanup(shouldFail: Boolean; log: List<String>);
begin
  try
    log.Add('open');
    if shouldFail then
      raise new Exception('failure');
  finally
    log.Add('closed');
  end;
end;

end.
