form = :(1 + 2)

println("type -> ", typeof(form))
println("args length -> ", length(form.args))
println("head operator -> ", form.args[1])
