# Execute directly from source with zero build artifacts: awk -f source-interpretation.awk
function hello() {
  print "Hello, Ada!"
}

BEGIN {
  hello()
}
