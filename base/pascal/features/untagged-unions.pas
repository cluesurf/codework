{$mode objfpc}{$H+}
program UntaggedUnions;

uses
  SysUtils;

type
  TFloatBits = record
    case Integer of
      0: (F: Single);
      1: (Bits: UInt32);
  end;

var
  Overlay: TFloatBits;
begin
  Overlay.F := 1.0;
  WriteLn('0x', IntToHex(Overlay.Bits, 8));
  WriteLn('size=', SizeOf(TFloatBits));
end.
