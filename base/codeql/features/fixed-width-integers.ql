class Int8 extends int {
  Int8() { this in [-128 .. 127] }
  int byteSize() { result = 1 }
}

class UInt16 extends int {
  UInt16() { this in [0 .. 65535] }
  int byteSize() { result = 2 }
}

from Int8 small, UInt16 port
where small = 127 and port = 65535
select small, small.byteSize(), port, port.byteSize()
