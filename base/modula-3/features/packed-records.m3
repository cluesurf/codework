MODULE PackedRecords;

IMPORT Ctypes;

TYPE
  Header = RECORD
    tag: Ctypes.unsigned_char;
    id: Ctypes.unsigned_int;
  END;

  PackedHeader = RECORD
    tag: BITS 8 FOR Ctypes.unsigned_char;
    id: BITS 32 FOR Ctypes.unsigned_int;
  END;

VAR
  normalSize := BYTESIZE (Header);
  packedSize := BYTESIZE (PackedHeader);
BEGIN
  EVAL normalSize;
  EVAL packedSize;
END PackedRecords.
