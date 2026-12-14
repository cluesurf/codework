Fixed width 8 bit cells storing 1 byte / 2 byte / 8 byte integers
Cell 0 small Int8 (127) / cells 1 to 2 port UInt16 (65535)
Cells 3 to 10 counter Int64 (1000000000000 little endian)

>>>>>>>>>>>++++++++++++++++  Set base 16 multiplier in cell 11
[
  <<<<<<<<<<<++++++++  Cell 0 = 128
  >>>>+  Cell 4 = 16 (counter byte 1 = 0x10)
  >++++++++++  Cell 5 = 160 (counter byte 2 base)
  >+++++++++++++  Cell 6 = 208 (counter byte 3 base)
  >++++++++++++++  Cell 7 = 224 (counter byte 4 base)
  >>>>>++  Cell 12 = 32 (space)
  >+++  Cell 13 = 48 (ASCII zero)
  <<-  Decrement loop counter in cell 11
]
<<<<<<<<<<<-  Cell 0 = 127 (Int8 max in 1 byte)
>-  Cell 1 = 255 (UInt16 low byte)
>-  Cell 2 = 255 (UInt16 high byte for 65535)
>>>+++++  Cell 5 = 165 (0xA5)
>++++  Cell 6 = 212 (0xD4)
>++++++++  Cell 7 = 232 (0xE8)

>>>>>>+.  Emit byte width 1 for Int8
<.  Emit space
>+.  Emit byte width 2 for UInt16
<.  Emit space
>++++++.  Emit byte width 8 for Int64
>++++++++++.  Emit newline
