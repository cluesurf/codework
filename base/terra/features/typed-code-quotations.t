local expr = `2 + 3 * 4
local opName = expr.tree.operator

terra evalQuoted() : int
    return [expr]
end

print(opName, expr:gettype(), evalQuoted())
