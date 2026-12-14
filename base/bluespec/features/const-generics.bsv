import Vector::*;

typedef Vector#(n, t) FixedVec#(numeric type n, type t);

function t safeHead(FixedVec#(n, t) vec) provisos (Add#(1, m, n));
    return vec[0];
endfunction

FixedVec#(3, Int#(32)) sample = cons(10, cons(20, cons(30, nil)));
Int#(32) headVal = safeHead(sample); // 10; FixedVec#(0, Int#(32)) rejected statically
