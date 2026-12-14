{$mode objfpc}{$H+}
program ExceptionsDemo;

uses
  SysUtils;

function ParsePositive(const Text: string): Integer;
begin
  Result := StrToInt(Text);
  if Result <= 0 then
    raise Exception.Create('Value must be positive');
end;

function SafePositive(const Text: string): Integer;
begin
  try
    Result := ParsePositive(Text);
  except
    on Exception do
      Result := 0;
  end;
end;

begin
  WriteLn(SafePositive('12'));
  WriteLn(SafePositive('-4'));
end.
