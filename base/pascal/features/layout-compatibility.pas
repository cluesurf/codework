{$mode objfpc}{$H+}
program LayoutCompatibility;

{$push}
{$packrecords C}
type
  TPacketHeader = record
    Tag: UInt8;
    Flags: UInt8;
    Length: UInt16;
  end;
{$pop}

var
  Header: TPacketHeader;
  BaseAddress: PtrUInt;
begin
  BaseAddress := PtrUInt(@Header);
  WriteLn('size: ', SizeOf(TPacketHeader));
  WriteLn('offsets: ',
    PtrUInt(@Header.Tag) - BaseAddress, ', ',
    PtrUInt(@Header.Flags) - BaseAddress, ', ',
    PtrUInt(@Header.Length) - BaseAddress);
end.
