typedef union tagged {
    Real Circle;
    struct { Real w; Real h; } Rect;
} Shape deriving (Eq);

function Real area(Shape shape);
    case (shape) matches
        tagged Circle .r: return 3.14159265 * r * r;
        tagged Rect { w: .w, h: .h }: return w * h;
    endcase
endfunction
