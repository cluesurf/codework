set(probeCount 0)

function(safeDivides divisor dividend outVar)
  set(result FALSE)
  if(NOT divisor EQUAL 0)
    math(EXPR rem "${dividend} % ${divisor}")
    if(rem EQUAL 0)
      set(result TRUE)
    endif()
  endif()
  set(${outVar} "${result}" PARENT_SCOPE)
endfunction()

safeDivides(0 10 ok)
message(STATUS "ok=${ok} probeCount=${probeCount}") # FALSE, 0
