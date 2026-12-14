{$mode objfpc}{$H+}
program PackedRecords;

type
  THeader = record
    Tag: Byte;
    Id: UInt32;
  end;

  TPackedHeader = packed record
    Tag: Byte;
    Id: UInt32;
  end;

begin
  WriteLn('Header: ', SizeOf(THeader));
  WriteLn('PackedHeader: ', SizeOf(TPackedHeader));
end.
