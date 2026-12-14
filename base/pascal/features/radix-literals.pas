{$mode objfpc}{$H+}
program RadixLiterals;

const
  BinaryValue = %101010;
  OctalValue = &52;
  HexValue = $2A;

begin
  WriteLn(BinaryValue);
  WriteLn(OctalValue);
  WriteLn(HexValue);
  WriteLn((BinaryValue = OctalValue) and (OctalValue = HexValue));
end.
