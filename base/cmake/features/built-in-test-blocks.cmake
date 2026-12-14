# CTest integrates directly into CMake with zero external test framework
function(add a b outVar)
  math(EXPR sum "${a} + ${b}")
  set(${outVar} "${sum}" PARENT_SCOPE)
endfunction()

enable_testing()
add(2 3 result)
if(NOT result EQUAL 5)
  message(FATAL_ERROR "Expected 5, got ${result}")
endif()
add_test(NAME add_check COMMAND ${CMAKE_COMMAND} -P ${CMAKE_CURRENT_LIST_FILE})
