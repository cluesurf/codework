# Base R provides 8-bit unsigned raw bytes and 32-bit signed integers (L),
# plus exact fixed-width binary serialization via writeBin().
small <- as.raw(127L)
port <- 65535L
counter <- 1000000000000

small_bytes <- length(writeBin(small, raw()))
port_bytes <- length(writeBin(port, raw(), size = 2L))
int32_bytes <- length(writeBin(2147483647L, raw(), size = 4L))
counter_bytes <- length(writeBin(counter, raw(), size = 8L))

print(c(
  raw_bytes = small_bytes,
  uint16_bytes = port_bytes,
  int32_bytes = int32_bytes,
  int32_maximum = .Machine$integer.max,
  double64_bytes = counter_bytes
))
