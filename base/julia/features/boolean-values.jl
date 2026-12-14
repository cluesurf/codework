is_ready = true
has_error = false

println("is_ready && !has_error -> ", is_ready && !has_error)
println("!is_ready || has_error -> ", !is_ready || has_error)
println("typeof(true) === Bool -> ", typeof(true) === Bool)

try
    if 1
        println("unreachable")
    end
catch error
    println("non-Bool condition rejected -> ", typeof(error))
end
