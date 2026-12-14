UNSAFE MODULE LayoutCompatibility;

IMPORT Ctypes, Word;

TYPE
  PacketHeader = RECORD
    tag: Ctypes.unsigned_char;
    flags: Ctypes.unsigned_char;
    length: Ctypes.unsigned_short;
  END;

VAR
  header := PacketHeader {tag := 1, flags := 2, length := 512};
  baseWord := LOOPHOLE (ADR (header), Word.T);
  tagOffset := Word.Minus (LOOPHOLE (ADR (header.tag), Word.T), baseWord);
  flagsOffset := Word.Minus (LOOPHOLE (ADR (header.flags), Word.T), baseWord);
  lengthOffset := Word.Minus (LOOPHOLE (ADR (header.length), Word.T), baseWord);
BEGIN
  <* ASSERT BYTESIZE (PacketHeader) = 4 *>
  <* ASSERT tagOffset = 0 *>
  <* ASSERT flagsOffset = 1 *>
  <* ASSERT lengthOffset = 2 *>
END LayoutCompatibility.
