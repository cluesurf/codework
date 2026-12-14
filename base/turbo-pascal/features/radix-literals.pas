program RadixLiterals;

function FromBase(s: string; base: Integer): Integer;
var
  i, acc: Integer;
begin
  acc := 0;
  for i := 1 to Length(s) do
    acc := acc * base + (Ord(s[i]) - Ord('0'));
  FromBase := acc;
end;

var
  binVal, octVal, hexVal: Integer;
begin
  hexVal := $2A;
  binVal := FromBase('101010', 2);
  octVal := FromBase('52', 8);
  WriteLn((binVal = 42) and (octVal = 42) and (hexVal = 42));
end.
