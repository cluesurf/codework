\ Reserve exact storage widths: 1-byte Int8, 2-byte UInt16, 8-byte Int64
create small-int8    1 allot
create port-uint16   2 allot
align
create counter-int64 8 allot

127 small-int8 c!
65535 port-uint16 w!
1000000000000 counter-int64 !

." Int8=" small-int8 c@ . ." bytes=" 1 . cr
." UInt16=" port-uint16 w@ . ." bytes=" 2 . cr
." Int64=" counter-int64 @ . ." bytes=" 1 cells . cr
