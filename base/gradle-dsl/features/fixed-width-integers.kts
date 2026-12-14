val small: Byte = 127
val port: UShort = 65535u
val counter: Long = 1_000_000_000_000L

println("small=$small (${Byte.SIZE_BYTES} byte, max=${Byte.MAX_VALUE})")
println("port=$port (${UShort.SIZE_BYTES} bytes, max=${UShort.MAX_VALUE})")
println("counter=$counter (${Long.SIZE_BYTES} bytes)")
