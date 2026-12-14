function h = hypotenuse(width, height)
    function s = square(value)
        s = value * value;
    endfunction
    h = sqrt(square(width) + square(height));
endfunction

disp(hypotenuse(3, 4)); // 5
