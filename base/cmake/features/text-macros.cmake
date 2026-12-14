# CMake macro() expands parameter references textually in caller scope
macro(MAX_VALUE a b outVar)
  math(EXPR _lhs "${a}")
  math(EXPR _rhs "${b}")
  if(_lhs GREATER _rhs)
    set(${outVar} "${_lhs}")
  else()
    set(${outVar} "${_rhs}")
  endif()
endmacro()

MAX_VALUE(10 25 highA)
MAX_VALUE("3 + 4" 6 highB)
message(STATUS "${highA} ${highB}") # 25 7
