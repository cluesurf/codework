program ExceptionsDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

function ParsePositive(const Text: string): Integer;
begin
  Result := StrToInt(Text);
  if Result <= 0 then
    raise EArgumentException.Create('Expected a positive integer');
end;

function SafePositive(const Text: string): Integer;
begin
  try
    Result := ParsePositive(Text);
  except
    on E: Exception do
      Result := 0;
  end;
end;

begin
  WriteLn(SafePositive('12'));
  WriteLn(SafePositive('-4'));
end.
