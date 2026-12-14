DIM octVal AS INTEGER
DIM hexVal AS INTEGER
DIM binVal AS INTEGER
octVal = &O52
hexVal = &H2A
binVal = 32 + 8 + 2 ' binary 101010 (or &B101010 in QB64)
PRINT binVal; octVal; hexVal; (binVal = octVal AND octVal = hexVal)
