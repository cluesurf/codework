def isReady :boolean := true
def hasError :boolean := false

println(isReady && !hasError)
println(!isReady || hasError)

try {
    def bad :boolean := 1
} catch problem {
    println("strict boolean rejected integer")
}
