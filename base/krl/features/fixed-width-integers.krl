[FixedWidths UNIT Basic
  <small (a Integer (BITS 8) (SIGNED T) (DEFAULT 127))>
  <port (a Integer (BITS 16) (SIGNED NIL) (DEFAULT 65535))>
  <counter (a Integer (BITS 64) (SIGNED T) (DEFAULT 1000000000000))>]

[SampleWidths UNIT Individual
  <SELF (a FixedWidths)>]

(DEFINEQ
  (byteWidth (unit slot)
    (IQUOTIENT (GETFACET unit slot 'BITS) 8)))

(LIST (byteWidth 'FixedWidths 'small)
      (byteWidth 'FixedWidths 'port)
      (byteWidth 'FixedWidths 'counter)) ; => (1 2 8)
