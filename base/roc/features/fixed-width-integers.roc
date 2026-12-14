module [small, port, counter]

# Fixed-width integer types carry guaranteed sizes: I8 (1B), U16 (2B), I64 (8B).
small : I8
small = 127i8

port : U16
port = 65535u16

counter : I64
counter = 1_000_000_000_000i64

expect small == Num.max_i8
expect port == Num.max_u16
expect counter == 1_000_000_000_000i64
