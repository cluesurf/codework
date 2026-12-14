struct Vec2 {
    x : double
    y : double
}

Vec2.metamethods.__add = terra(a : Vec2, b : Vec2) : Vec2
    return Vec2 { a.x + b.x, a.y + b.y }
end

terra sumVec() : Vec2
    return Vec2 { 1.0, 2.0 } + Vec2 { 3.0, 4.0 }
end

local v = sumVec()
print(v.x, v.y)
