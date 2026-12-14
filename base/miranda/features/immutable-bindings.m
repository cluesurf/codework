|| Bindings are single-assignment and cannot be reassigned in the same scope
port :: num
port = 8080

next_port :: num
next_port = port + 1

|| Writing a second equation `port = 9090` is a compile-time redefinition error
