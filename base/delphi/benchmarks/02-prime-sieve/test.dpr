program PrimeSieve;

{$APPTYPE CONSOLE}
{$H+}

uses
  SysUtils, code;

var
  Limit, Count, LastPrime, Sum: Int64;
begin
  Limit := 1000000;
  if ParamCount >= 1 then
    Limit := StrToInt64Def(ParamStr(1), 1000000);

  SievePrimes(Limit, Count, LastPrime, Sum);
  WriteLn(Count, ' ', LastPrime, ' ', Sum);
end.
