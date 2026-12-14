set(words "ant" "bear" "cat")
set(totalLen 0)
foreach(word IN LISTS words)
  string(LENGTH "${word}" len)
  math(EXPR totalLen "${totalLen} + ${len}")
endforeach()
message(STATUS "${totalLen}") # 10
