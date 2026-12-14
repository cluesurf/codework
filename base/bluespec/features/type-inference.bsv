import Vector::*;

function Int#(32) sumDoubled();
    Vector#(3, Int#(32)) nums = cons(1, cons(2, cons(3, nil)));
    function dbl(x) = x * 2;
    let doubled = map(dbl, nums);
    let total = foldr(\+ , 0, doubled);
    return total; // 12
endfunction
