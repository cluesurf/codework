# Interactive Julia REPL session:
# julia> x = 21
# 21
# julia> x * 2
# 42

session = Module()
Core.eval(session, Meta.parse("x = 21"))
result = Core.eval(session, Meta.parse("x * 2"))
println("REPL output -> ", result)
