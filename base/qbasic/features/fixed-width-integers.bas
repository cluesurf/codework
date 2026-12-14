' QBasic fixed-width numeric types: INTEGER (2B), LONG (4B), DOUBLE (8B)
DIM small AS INTEGER
DIM port AS LONG
DIM counter AS DOUBLE
small = 127
port = 65535
counter = 1000000000000#
PRINT LEN(small); LEN(port); LEN(counter)
