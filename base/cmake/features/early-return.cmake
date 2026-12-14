function(first_even outVar)
  foreach(n IN LISTS ARGN)
    math(EXPR rem "${n} % 2")
    if(rem EQUAL 0)
      set(${outVar} "${n}" PARENT_SCOPE)
      return()
    endif()
  endforeach()
  set(${outVar} -1 PARENT_SCOPE)
endfunction()

first_even(found 3 7 8 10)
message(STATUS "${found}") # 8
