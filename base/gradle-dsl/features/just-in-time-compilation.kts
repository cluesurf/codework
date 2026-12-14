import java.lang.management.ManagementFactory

fun sumStep(limit: Long): Long {
    var total = 0L
    var current = 1L
    while (current <= limit) {
        total += current
        current += 1L
    }
    return total
}

var result = 0L
repeat(200) {
    result = sumStep(100_000L)
}

val compiler = ManagementFactory.getCompilationMXBean()
println("sum=$result")
println("jit=${compiler.name}, compileMs=${compiler.totalCompilationTime}")
