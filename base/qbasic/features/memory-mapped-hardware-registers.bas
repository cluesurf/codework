' Write bit-packed UART control word (baudDivider=12 in bits 1..7, enable=1 in bit 0)
DIM enableBit AS INTEGER
DIM baudDivider AS INTEGER
DIM rawWord AS INTEGER
enableBit = 1
baudDivider = 12
rawWord = (baudDivider * 2) OR enableBit
DEF SEG = &H4000
POKE &H1000, rawWord AND &HFF
PRINT HEX$(PEEK(&H1000))
DEF SEG
