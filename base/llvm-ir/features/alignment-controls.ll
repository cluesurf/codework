; Explicit 64-byte cache-line alignment on storage
%CacheLineCounter = type { i64 }
@counter = global %CacheLineCounter zeroinitializer, align 64

define i64 @addressMod64() {
entry:
  %addr = ptrtoint ptr @counter to i64
  %rem = urem i64 %addr, 64
  ret i64 %rem
}
