program RadixLiterals;

{$APPTYPE CONSOLE}

function ParseOctal(const Digits: string): Integer;
var
  Ch: Char;
begin
  Result := 0;
  for Ch in Digits do
    Result := Result * 8 + (Ord(Ch) - Ord('0'));
end;

const
  BinaryValue = %101010;
  HexValue = $2A;

var
  OctalValue: Integer;
begin
  OctalValue := ParseOctal('52');
  WriteLn((BinaryValue = 42) and (HexValue = 42) and (OctalValue = 42));
end.
