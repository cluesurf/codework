// HotSpot tiered JIT compiles hot Gosu JVM bytecode loops into native code:
// gosu -J-XX:+PrintCompilation just-in-time-compilation.gs
function sumStep(n : int) : long {
  var total : long = 0L
  for (i in 1..n) {
    total += i
  }
  return total
}

var result : long = 0L
for (round in 1..200) {
  result = sumStep(100000)
}
print(result)
