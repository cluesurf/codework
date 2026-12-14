function shadow_value()::Int
    let value = "42"
        let value = parse(Int, value)
            let value = value * 2
                return value
            end
        end
    end
end

println("final value -> ", shadow_value())
