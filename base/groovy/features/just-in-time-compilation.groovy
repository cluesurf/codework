// HotSpot tiered JIT compiles hot Groovy bytecode paths to native machine code:
// groovy -J-XX:+PrintCompilation just-in-time-compilation.groovy
import groovy.transform.CompileStatic

@CompileStatic
long sumStep(int n) {
    long sum = 0L
    for (int i = 1; i <= n; i++) {
        sum += i
    }
    return sum
}

long result = 0L
for (int round = 0; round < 200; round++) {
    result = sumStep(100_000)
}
assert result == 5_000_050_000L
println result
