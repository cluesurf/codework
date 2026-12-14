# Command names in CMake fold case (SET, set, Set are identical)
SET(TotalCount 0)
function(IncrementCount varName)
  math(EXPR next "${${varName}} + 1")
  set(${varName} "${next}" PARENT_SCOPE)
endfunction()

incrementcount(TotalCount)
INCREMENTCOUNT(TotalCount)
message(STATUS "${TotalCount}") # 2
