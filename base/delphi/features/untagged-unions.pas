program UntaggedUnions;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TFloatBits = record
    case Integer of
      0: (F: Single);
      1: (Bits: UInt32);
  end;

var
  Value: TFloatBits;
begin
  Value.F := 1.0;
  WriteLn('0x', IntToHex(Value.Bits, 8));
  WriteLn(SizeOf(TFloatBits));
end.
