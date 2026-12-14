{$mode objfpc}{$H+}
program InfixApplication;

type
  TNumber = record
    Value: Integer;
  end;

function MakeNumber(Value: Integer): TNumber;
begin
  Result.Value := Value;
end;

function Divides(Divisor, Dividend: Integer): Boolean;
begin
  Result := (Divisor <> 0) and ((Dividend mod Divisor) = 0);
end;

operator in (const Left, Right: TNumber): Boolean;
begin
  Result := Divides(Left.Value, Right.Value);
end;

begin
  WriteLn(MakeNumber(3) in MakeNumber(12));
  WriteLn(MakeNumber(5) in MakeNumber(12));
end.
