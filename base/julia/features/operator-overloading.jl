struct Vec2
    x::Int
    y::Int
end

Base.:+(left::Vec2, right::Vec2) = Vec2(left.x + right.x, left.y + right.y)

result = Vec2(1, 2) + Vec2(3, 4)
println(result)
