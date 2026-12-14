# Local nested procedures stay scoped inside their enclosing procedure body.
Hypotenuse := proc(width::numeric, height::numeric)
    local Square;
    Square := proc(value::numeric)
        return value * value;
    end proc;
    return evalf(sqrt(Square(width) + Square(height)));
end proc:

print(Hypotenuse(3.0, 4.0));  # 5.0
print(Hypotenuse(5.0, 12.0)); # 13.0
