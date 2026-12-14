use framework "Foundation"

set small to current application's NSNumber's numberWithChar:127
set port to current application's NSNumber's numberWithUnsignedShort:65535
set counter to current application's NSNumber's numberWithLongLong:1000000000000
-- Fixed-width C storage sizes: Int8 = 1 byte, UInt16 = 2 bytes, Int64 = 8 bytes
return {small's intValue(), port's intValue(), counter's longLongValue(), {1, 2, 8}}
