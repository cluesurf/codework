set(greeting "Hello, \"world\"\n")
string(LENGTH "${greeting}" len)
message(STATUS "length=${len}")
