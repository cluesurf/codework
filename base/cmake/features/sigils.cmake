# CMake uses ${...} variable dereference sigils across scalars, lists, and cached keys
set(count 2)
set(scores 10 20)
set(meta_active 1 CACHE INTERNAL "active flag")

list(LENGTH scores scoreCount)
math(EXPR total "${count} + ${scoreCount}")
message(STATUS "total=${total} active=$CACHE{meta_active}") # total=4
