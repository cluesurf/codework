magic = b"PNG\x0a"

println("bytes -> ", Int.(collect(magic)))
println("length -> ", length(magic))
