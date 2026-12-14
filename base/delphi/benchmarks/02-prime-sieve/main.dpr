program PrimeSieve;

{$APPTYPE CONSOLE}
{$H+}

uses
  SysUtils;

var
  Limit, P, M, Count, LastPrime, Sum, I: Int64;
  IsPrime: array of Byte;
begin
  Limit := 1000000;
  if ParamCount >= 1 then
    Limit := StrToInt64Def(ParamStr(1), 1000000);

  if Limit < 2 then
  begin
    WriteLn('0 0 0');
    Exit;
  end;

  SetLength(IsPrime, Limit + 1);
  FillChar(IsPrime[0], Length(IsPrime), 1);
  IsPrime[0] := 0;
  IsPrime[1] := 0;

  P := 2;
  while P * P <= Limit do
  begin
    if IsPrime[P] <> 0 then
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

  Count := 0;
  LastPrime := 0;
  Sum := 0;
  for I := 2 to Limit do
  begin
    if IsPrime[I] <> 0 then
    begin
      Inc(Count);
      LastPrime := I;
      Inc(Sum, I);
    end;
  end;

  WriteLn(Count, ' ', LastPrime, ' ', Sum);
end.
