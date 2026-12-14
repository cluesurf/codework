module [port, next_port]

port : U16
port = 8080

next_port : U16
next_port = port + 1

# Reassigning `port = 9090` is rejected at compile time in Roc.
expect port == 8080
expect next_port == 8081
