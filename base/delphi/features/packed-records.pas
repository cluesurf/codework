program PackedRecords;

{$APPTYPE CONSOLE}

type
  THeader = record
    Tag: UInt8;
    Id: UInt32;
  end;

  TPackedHeader = packed record
    Tag: UInt8;
    Id: UInt32;
  end;

begin
  WriteLn('Header=', SizeOf(THeader));
  WriteLn('PackedHeader=', SizeOf(TPackedHeader));
end.
