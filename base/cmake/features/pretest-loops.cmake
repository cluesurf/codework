function(halvings n outVar)
  set(steps 0)
  while(n GREATER 1)
    math(EXPR n "${n} / 2")
    math(EXPR steps "${steps} + 1")
  endwhile()
  set(${outVar} "${steps}" PARENT_SCOPE)
endfunction()

halvings(1 zeroSteps)
halvings(16 fourSteps)
message(STATUS "${zeroSteps} ${fourSteps}") # 0 4
