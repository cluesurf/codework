CREATE CURSOR widths (c64 Y)
INSERT INTO widths VALUES (NTOM(1000000000000))

LOCAL small, port, counter, smallBytes, portBytes
small = 127
port = 65535
counter = widths.c64
smallBytes = BINTOC(small, "1S")
portBytes = CHR(BITAND(port, 255)) + CHR(BITRSHIFT(port, 8))

? LEN(smallBytes)  && 1 byte (Int8)
? LEN(portBytes)   && 2 bytes (UInt16)
? FSIZE("c64")     && 8 bytes (64-bit)
