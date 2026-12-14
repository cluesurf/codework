typedef union tagged {
    Real Circle;
    struct { Real width; Real height; } Rectangle;
} Shape deriving (Eq);

function Real area(Shape shape);
    case (shape) matches
        tagged Circle .r: return 3.14159265 * r * r;
        tagged Rectangle { width: .w, height: .h }: return w * h;
    endcase
endfunction

Real a1 = area(tagged Circle 2.0); // 12.56637
Real a2 = area(tagged Rectangle { width: 3.0, height: 4.0 }); // 12.0
