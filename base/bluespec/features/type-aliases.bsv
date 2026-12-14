typedef Tuple2#(Real, Real) Point2D;

function Real manhattan(Point2D p);
    return abs(tpl_1(p)) + abs(tpl_2(p));
endfunction

Real dist = manhattan(tuple2(3.0, 4.0)); // 7.0
