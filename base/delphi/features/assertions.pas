program AssertionsDemo;

{$APPTYPE CONSOLE}
{$ASSERTIONS ON}

uses
  System.SysUtils;

function PositiveRatio(Numerator, Denominator: Integer): Integer;
begin
  Assert(Denominator > 0, 'Denominator must be positive');
  Result := Numerator div Denominator;
end;

begin
  WriteLn(PositiveRatio(10, 2));
  try
    WriteLn(PositiveRatio(10, 0));
  except
    on E: EAssertionFailed do
      WriteLn('assertion failed: ', E.Message);
  end;
end.
