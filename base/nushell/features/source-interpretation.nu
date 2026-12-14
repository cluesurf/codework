# Execute directly from plain source with zero build artifacts:
#   nu hello.nu
def hello []: nothing -> nothing {
  print "Hello, Ada!"
}

hello
