program LayoutCompatibility;

{$APPTYPE CONSOLE}
{$ALIGN 4}

type
  TPacketHeader = record
    Tag: UInt8;
    Flags: UInt8;
    Length: UInt16;
  end;

var
  Header: TPacketHeader;
  BaseAddress: NativeUInt;
begin
  BaseAddress := NativeUInt(@Header);
  WriteLn('size=', SizeOf(TPacketHeader));
  WriteLn('offsets=',
    NativeUInt(@Header.Tag) - BaseAddress, ',',
    NativeUInt(@Header.Flags) - BaseAddress, ',',
    NativeUInt(@Header.Length) - BaseAddress);
end.
