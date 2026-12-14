program ArrayLiterals;

{$APPTYPE CONSOLE}

var
  Primes: TArray<Integer>;
begin
  Primes := [2, 3, 5, 7, 11];
  WriteLn('(', Length(Primes), ', ', Primes[0], ', ', Primes[High(Primes)], ')');
end.
