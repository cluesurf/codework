function(classifySign n outVar)
  if(n GREATER 0)
    set(result "positive")
  elseif(n LESS 0)
    set(result "negative")
  else()
    set(result "zero")
  endif()
  set(${outVar} "${result}" PARENT_SCOPE)
endfunction()

classifySign(-4 label)
message(STATUS "${label}") # negative
