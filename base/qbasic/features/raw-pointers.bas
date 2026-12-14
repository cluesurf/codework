DIM count AS INTEGER
DIM offset AS INTEGER
count = 10
DEF SEG = VARSEG(count)
offset = VARPTR(count)
' Write 25 (little-endian 16-bit word) directly into count's memory slot
POKE offset, 25
POKE offset + 1, 0
DEF SEG
PRINT count
