module tagged_unions;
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
            tagged Circle .radius: return 3.141592653589793 * radius * radius;
            tagged Rect   .rect:   return rect.width * rect.height;
        endcase
    endfunction

    initial begin
        automatic shape_t circle = tagged Circle 2.0;
        automatic shape_t rectangle = tagged Rect '{width: 3.0, height: 4.0};
        $display("circle=%0.5f rect=%0.1f", area(circle), area(rectangle));
    end
endmodule
