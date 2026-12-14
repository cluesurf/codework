typedef union tagged {
    Real Circle;
    struct { Real width; Real height; } Rect;
} Shape deriving (Eq);

function Real area(Shape shape);
    case (shape) matches
        tagged Circle .radius: return 3.14159265 * radius * radius;
        tagged Rect { width: .w, height: .h }: return w * h;
    endcase
endfunction
