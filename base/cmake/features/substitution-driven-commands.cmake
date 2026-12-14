# Dispatch a command name and operator stored in variables
set(cmd "math")
set(op "+")
cmake_language(CALL ${cmd} EXPR result "6 ${op} 7")
message(STATUS "${result}") # 13
