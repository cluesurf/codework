import Vector::*;

function Int#(32) addOne(Int#(32) x) = x + 1;
function Int#(32) square(Int#(32) x) = x * x;

function Int#(32) applyPipeline(Int#(32) seed);
    Vector#(2, function Int#(32) f(Int#(32) x)) ops = cons(addOne, cons(square, nil));
    Int#(32) acc = seed;
    for (Integer i = 0; i < 2; i = i + 1)
        acc = ops[i](acc);
    return acc; // 3 -> 4 -> 16
endfunction
