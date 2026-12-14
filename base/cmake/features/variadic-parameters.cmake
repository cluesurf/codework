function(sumAll outVar)
  set(total 0)
  foreach(val IN LISTS ARGN)
    math(EXPR total "${total} + ${val}")
  endforeach()
  set(${outVar} "${total}" PARENT_SCOPE)
endfunction()

sumAll(result 1 2 3 4)
message(STATUS "${result}") # 10
