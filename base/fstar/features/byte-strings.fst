module ByteStrings

module B = FStar.Bytes
module U8 = FStar.UInt8

let magic : B.bytes = B.bytes_of_hex "504E470A"

let magic_length : nat = B.length magic

let magic_octets (b : B.bytes{B.length b == 4}) : list nat =
  [ U8.v (B.index b 0);
    U8.v (B.index b 1);
    U8.v (B.index b 2);
    U8.v (B.index b 3) ]
