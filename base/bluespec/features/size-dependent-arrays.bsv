import Vector::*;

function Real dot(Vector#(n, Real) a, Vector#(n, Real) b);
    Vector#(n, Real) products = zipWith(\* , a, b);
    return foldr(\+ , 0.0, products);
endfunction

Vector#(2, Real) u = cons(1.0, cons(2.0, nil));
Vector#(2, Real) v = cons(3.0, cons(4.0, nil));
Real prod = dot(u, v); // 11.0; Vector#(2, Real) vs Vector#(3, Real) fails typecheck
