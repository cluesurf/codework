MODULE FixedWidthInts;

  PROCEDURE ReportSizes* (OUT bSize, sSize, lSize: INTEGER);
    VAR
      small: BYTE;
      port: CHAR;
      counter: LONGINT;
  BEGIN
    small := 127;
    port := 0FFFFX;
    counter := 1000000000000;
    bSize := SIZE(BYTE);
    sSize := SIZE(CHAR);
    lSize := SIZE(LONGINT);
    ASSERT((small = 127) & (ORD(port) = 65535) & (counter > 0))
  END ReportSizes;

END FixedWidthInts.
