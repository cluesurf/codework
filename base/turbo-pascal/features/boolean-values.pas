program BooleanValues;
var
  isReady, hasError: Boolean;
begin
  isReady := True;
  hasError := False;
  WriteLn(isReady and (not hasError)); { True }
  WriteLn((not isReady) or hasError);  { False }
  { Integer 1 cannot be used directly as Boolean }
end.
