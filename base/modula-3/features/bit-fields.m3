MODULE BitFields;

TYPE
  PacketFlags = RECORD
    version: BITS 3 FOR [0..7];
    priority: BITS 2 FOR [0..3];
    active: BITS 1 FOR [0..1];
  END;

VAR
  flags := PacketFlags {version := 5, priority := 3, active := 1};
  packedBytes: INTEGER;
BEGIN
  packedBytes := BYTESIZE (PacketFlags);
  <* ASSERT flags.version = 5 *>
  <* ASSERT flags.priority = 3 *>
  <* ASSERT flags.active = 1 *>
  EVAL packedBytes;
END BitFields.
