# Julia's type-inference and optimization compiler (Core.Compiler) and parser
# (JuliaSyntax.jl) are written in Julia itself and bootstrapped during build.

inferred_return = Core.Compiler.return_type(+, Tuple{Int, Int})
println("Core.Compiler inferred (+)(Int, Int) -> ", inferred_return)
