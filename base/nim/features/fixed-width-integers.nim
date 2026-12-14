let small: int8 = 127'i8
let port: uint16 = 65535'u16
let counter: int64 = 1_000_000_000_000'i64

echo sizeof(small), " ", high(int8)
echo sizeof(port), " ", high(uint16)
echo sizeof(counter), " ", counter
