# Mangle /number is a fixed-width signed 64-bit integer (8 bytes).
Decl int_sample(Kind, Value, ByteSize) bound [/name, /number, /number].

int_sample(/int8, 127, 1).
int_sample(/uint16, 65535, 2).
int_sample(/int64, 1000000000000, 8).

valid_int8(V) :- int_sample(/int8, V, _), :ge(V, -128), :le(V, 127).
valid_uint16(V) :- int_sample(/uint16, V, _), :ge(V, 0), :le(V, 65535).
