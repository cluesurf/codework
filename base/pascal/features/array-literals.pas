{$mode objfpc}{$H+}
program ArrayLiterals;

type
  TIntArray = array of Integer;

procedure InspectPrimes(out Count, First, Last: Integer);
var
  Primes: TIntArray;
begin
  Primes := [2, 3, 5, 7, 11];
  Count := Length(Primes);
  First := Primes[Low(Primes)];
  Last := Primes[High(Primes)];
end;

var
  Count, First, Last: Integer;
begin
  InspectPrimes(Count, First, Last);
  WriteLn(Count, ', ', First, ', ', Last);
end.
