module MathTools
    square(value::Int)::Int = value * value

    module Tests
        using ..MathTools: square

        function run()::Symbol
            @assert square(5) == 25
            return :passed
        end
    end
end

println("MathTools.square(5) -> ", MathTools.square(5))
println("MathTools.Tests.run() -> ", MathTools.Tests.run())
