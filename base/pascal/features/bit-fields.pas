{$mode objfpc}{$H+}
program BitFields;

type
  TThreeBit = 0..7;
  TTwoBit = 0..3;
  TOneBit = 0..1;

  TPacketFlags = bitpacked record
    Version: TThreeBit;
    Priority: TTwoBit;
    Active: TOneBit;
  end;

var
  Flags: TPacketFlags;
begin
  Flags.Version := 5;
  Flags.Priority := 3;
  Flags.Active := 1;
  WriteLn(Flags.Version, ', ', Flags.Priority, ', ', Flags.Active);
  WriteLn('size=', SizeOf(TPacketFlags));
end.
