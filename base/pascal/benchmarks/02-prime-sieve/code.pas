{$mode objfpc}{$H+}
unit code;

interface

procedure SievePrimes(Limit: Int64; out Count, LastPrime, Sum: Int64);

implementation

procedure SievePrimes(Limit: Int64; out Count, LastPrime, Sum: Int64);
var
  P, M, I: Int64;
  IsPrime: array of Byte;
begin
  Count := 0;
  LastPrime := 0;
  Sum := 0;

  if Limit < 2 then
    Exit;

  SetLength(IsPrime, Limit + 1);
  FillChar(IsPrime[0], Length(IsPrime), 1);
  IsPrime[0] := 0;
  IsPrime[1] := 0;

  P := 2;
  while P * P <= Limit do
  begin
    if IsPrime[P] = 1 then
    begin
      M := P * P;
      while M <= Limit do
      begin
        IsPrime[M] := 0;
        Inc(M, P);
      end;
    end;
    Inc(P);
  end;

  for I := 2 to Limit do
  begin
    if IsPrime[I] = 1 then
    begin
      Inc(Count);
      LastPrime := I;
      Inc(Sum, I);
    end;
  end;
end;

end.
