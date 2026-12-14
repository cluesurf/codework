! Align CacheLineCounter to a 64-byte boundary
.section ".data"
.align 64
.global cache_line_counter
cache_line_counter:
    .xword 0

.section ".text"
.global counter_alignment_mod64
counter_alignment_mod64:
    sethi %hi(cache_line_counter), %o0
    or %o0, %lo(cache_line_counter), %o0
    retl
    and %o0, 63, %o0
