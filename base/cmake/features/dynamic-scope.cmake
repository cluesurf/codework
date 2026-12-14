set(scale 2)

function(scaled value outVar)
  math(EXPR res "${value} * ${scale}")
  set(${outVar} "${res}" PARENT_SCOPE)
endfunction()

function(withScaleTen value outVar)
  set(scale 10)
  scaled(${value} res)
  set(${outVar} "${res}" PARENT_SCOPE)
endfunction()

scaled(4 topRes)         # 8
withScaleTen(4 nestedRes) # 40
message(STATUS "${topRes} ${nestedRes}")
