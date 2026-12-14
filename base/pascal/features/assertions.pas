{$mode objfpc}{$H+}{$assertions on}
program AssertionsDemo;

uses
  SysUtils;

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
    on Failure: EAssertionFailed do
      WriteLn('assertion failed: ', Failure.Message);
  end;
end.
