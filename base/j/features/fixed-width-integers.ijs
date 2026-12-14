NB. Fixed-width integer packing uses a. (1-byte) and 3!:4 (2-, 4-, 8-byte ints).
small_bytes =: 127 { a.
port_bytes =: (256 256 #: 65535) { a.
counter_bytes =: 3 (3!:4) 1000000000000

size_i8 =: # , small_bytes    NB. 1 byte
size_u16 =: # port_bytes      NB. 2 bytes
size_i64 =: # counter_bytes   NB. 8 bytes
ok =: (size_i8 = 1) *. (size_u16 = 2) *. (size_i64 = 8)
