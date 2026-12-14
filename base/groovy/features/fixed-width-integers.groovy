byte small = 127
char port = 65535
long counter = 1_000_000_000_000L

assert Byte.BYTES == 1 && small == 127
assert Character.BYTES == 2 && (port as int) == 65535
assert Long.BYTES == 8 && counter == 1_000_000_000_000L
println "byte=${Byte.BYTES}B char=${Character.BYTES}B long=${Long.BYTES}B"
