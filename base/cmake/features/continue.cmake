set(items 3 -1 4 -2 5)
set(total 0)
foreach(item IN LISTS items)
  if(item LESS 0)
    continue()
  endif()
  math(EXPR total "${total} + ${item}")
endforeach()
message(STATUS "${total}") # 12
