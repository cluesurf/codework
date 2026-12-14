# AWK engines such as gawk and mawk compile source to VM bytecode before running.
# Inspect emitted VM bytecode with mawk: mawk -W dump -f bytecode-virtual-machine.awk
# Run on the managed AWK bytecode VM:    awk -f bytecode-virtual-machine.awk
function hello() {
  print "Hello, Ada!"
}

BEGIN {
  hello()
}
