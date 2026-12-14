Hypotenuse := function(width, height)
    local Square;
    Square := function(value)
        return value * value;
    end;
    return Sqrt(Float(Square(width) + Square(height)));
end;

Print(Hypotenuse(3, 4), "\n");
