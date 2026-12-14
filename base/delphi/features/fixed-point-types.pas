program FixedPointTypes;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMoney = Currency;

var
  Sum, Doubled: TMoney;
begin
  Sum := 12.50 + 3.75;
  Doubled := TMoney(10.00) * 2;
  WriteLn(CurrToStrF(Sum, ffFixed, 2));
  WriteLn(CurrToStrF(Doubled, ffFixed, 2));
end.
