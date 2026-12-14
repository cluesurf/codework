  PROGRAM
  MAP
  END
small   BYTE(127)
port    USHORT(65535)
counter INT64(1000000000000)

  CODE
  MESSAGE('BYTE=' & SIZE(small) & ' USHORT=' & SIZE(port) & ' INT64=' & SIZE(counter))
