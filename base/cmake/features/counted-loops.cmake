set(total 0)
foreach(i RANGE 1 5 1)
  math(EXPR total "${total} + (${i} * ${i})")
endforeach()
message(STATUS "${total}") # 55
