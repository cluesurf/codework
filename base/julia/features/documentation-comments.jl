"""
    double(number::Real) -> Real

Multiply `number` by 2 and return the resulting value.

# Arguments
- `number::Real`: numeric input to scale.

# Returns
- The doubled numeric value `2 * number`.
"""
function double(number::Real)
    return 2 * number
end

println("double(6) -> ", double(6))
