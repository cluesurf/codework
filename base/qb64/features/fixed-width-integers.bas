Option _Explicit

Dim small As _Byte
Dim port As _Unsigned Integer
Dim counter As _Integer64

small = 127
port = 65535
counter = 1000000000000&&

Print small; "bytes:"; Len(small)
Print port; "bytes:"; Len(port)
Print counter; "bytes:"; Len(counter)
End
