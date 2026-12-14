function area = circleArea(radius)
    area = %pi * radius * radius;
endfunction

ieee(2); // allow %inf and %nan results instead of halting
a = circleArea(2.5);   // 19.634954084936208
posInf = 1.0 / 0.0;    // %inf
notNum = 0.0 / 0.0;    // %nan
disp(a);
disp([isinf(posInf), isnan(notNum), notNum <> notNum]); // T  T  T
