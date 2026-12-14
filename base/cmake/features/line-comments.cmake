# Full-line comment: computes twice the given integer
function(doubleValue n outVar)
  math(EXPR doubled "${n} * 2") # trailing comment: multiply n by 2
  set(${outVar} "${doubled}" PARENT_SCOPE)
endfunction()

doubleValue(21 answer)
message(STATUS "${answer}") # 42
