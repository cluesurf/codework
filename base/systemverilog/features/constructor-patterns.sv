module constructor_patterns;
    typedef struct {
        real width;
        real height;
    } rect_t;

    typedef union tagged {
        real   Circle;
        rect_t Rect;
    } shape_t;

    function automatic real area(shape_t shape);
        case (shape) matches
            tagged Circle .r:      return 3.141592653589793 * r * r;
            tagged Rect '{.w, .h}: return w * h;
        endcase
    endfunction

    initial begin
        automatic shape_t rect_shape = tagged Rect '{3.0, 4.0};
        automatic shape_t circle_shape = tagged Circle 2.0;
        $display("rect=%0.1f circle=%0.3f", area(rect_shape), area(circle_shape));
    end
endmodule
