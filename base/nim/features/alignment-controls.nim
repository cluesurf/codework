type
  CacheLineCounter = object
    count {.align(64).}: int64

var counter = CacheLineCounter(count: 0)
echo alignof(CacheLineCounter)
echo cast[uint](addr counter) mod 64
