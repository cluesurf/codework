% Nested functions stay scoped inside their enclosing function
assert(hypotenuse(3.0, 4.0) == 5.0);
assert(hypotenuse(5.0, 12.0) == 13.0);

function result = hypotenuse(width, height)
    function squared = square(value)
        squared = value * value;
    end

    result = sqrt(square(width) + square(height));
end
