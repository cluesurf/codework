vim9script

final port = 8080
var nextPort = port + 1
echo [port, nextPort]
# Reassigning port = 9090 fails with E46: Cannot change read-only variable
