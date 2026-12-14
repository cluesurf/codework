{$N+}
program UntaggedUnions;
type
  TFloatBits = record
    case Integer of
      0: (F: Single);
      1: (Bits: LongInt);
  end;
var
  u: TFloatBits;
begin
  u.F := 1.0;
  WriteLn(u.Bits = $3F800000); { True }
end.
