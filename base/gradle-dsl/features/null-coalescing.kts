fun resolveTimeout(configured: Int?): Int = configured ?: 30

println(resolveTimeout(null))
println(resolveTimeout(0))
println(resolveTimeout(10))
